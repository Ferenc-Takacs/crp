/*____________________________________________________________________________
		Copyright (C) 2002 PGP Corporation
        All rights reserved.

        $Id: CTaxiCipher.cpp, Exp $
____________________________________________________________________________*/

#include "pgpClassesConfig.h"
#include "pgpDiskPubTypes.h"
#include "CFile.h"

#include "CCRC32.h"

typedef unsigned char		word8;	
typedef unsigned short		word16;	
typedef unsigned int		word32;

#include "pgpDiskAES.h"
#include "pgpDiskAESBoxes.h"
#include "CTaxiCipher.h"

#include "pgpClientErrors.h"

_USING_PGP

// Class CTaxiCipher member functions

//#define _LOGG_

#ifdef _LOGG_

typedef char CHAR,*PCHAR;
//#define INT_MAX 2147483647
#define MB_LEN_MAX 2
#define CVTBUFSIZE (309+40) // # of digits in max. dp value + slop
#define BUFFERSIZE    512
#define MAXPRECISION  BUFFERSIZE
#define FL_SIGN       0x00001   // put plus or minus in front
#define FL_SIGNSP     0x00002   // put space or minus in front
#define FL_LEFT       0x00004   // left justify
#define FL_LEADZERO   0x00008   // pad with leading zeros
#define FL_LONG       0x00010   // long value given
#define FL_SHORT      0x00020   // short value given
#define FL_SIGNED     0x00040   // signed data given
#define FL_ALTERNATE  0x00080   // alternate form requested
#define FL_NEGATIVE   0x00100   // value is negative
#define FL_FORCEOCTAL 0x00200   // force leading '0' for octals
#define FL_LONGDOUBLE 0x00400   // long double value given
#define FL_WIDECHAR   0x00800   // wide characters
#define FL_I64        0x08000   // __int64 value given
enum STATE {
   ST_NORMAL,          // normal state; outputting literal chars
   ST_PERCENT,         // just read '%'
   ST_FLAG,            // just read flag character
   ST_WIDTH,           // just read width specifier
   ST_DOT,             // just read '.'
   ST_PRECIS,          // just read precision specifier
   ST_SIZE,            // just read size specifier
   ST_TYPE,            // just read type specifier
   NUMSTATES
};
enum CHARTYPE {
   CH_OTHER,           // character with no special meaning
   CH_PERCENT,         // '%'
   CH_DOT,             // '.'
   CH_STAR,            // '*'
   CH_ZERO,            // '0'
   CH_DIGIT,           // '1'..'9'
   CH_FLAG,            // ' ', '+', '-', '#'
   CH_SIZE,            // 'h', 'l', 'L', 'N', 'F', 'w'
   CH_TYPE             // type specifying character
};
static char lookuptable[] = {
   0x06, 0x00, 0x00, 0x06, 0x00, 0x01, 0x00, 0x00,
   0x10, 0x00, 0x03, 0x06, 0x00, 0x06, 0x02, 0x10,
   0x04, 0x45, 0x45, 0x45, 0x05, 0x05, 0x05, 0x05,
   0x05, 0x35, 0x30, 0x00, 0x50, 0x00, 0x00, 0x00,
   0x00, 0x20, 0x28, 0x38, 0x50, 0x58, 0x07, 0x08,
   0x00, 0x37, 0x30, 0x30, 0x57, 0x50, 0x07, 0x00,
   0x00, 0x20, 0x20, 0x08, 0x00, 0x00, 0x00, 0x00,
   0x08, 0x60, 0x60, 0x60, 0x60, 0x60, 0x60, 0x00,
   0x00, 0x70, 0x70, 0x78, 0x78, 0x78, 0x78, 0x08,
   0x07, 0x08, 0x00, 0x00, 0x07, 0x00, 0x08, 0x08,
   0x08, 0x00, 0x00, 0x08, 0x08, 0x08, 0x00, 0x08,
   0x08
};
static char *__nullstring = "(null)";  // string to print on null ptr
static wchar_t *__wnullstring = L"(null)";// string to print on null ptr

#define find_char_class(c)              \
CHARTYPE((c) < ' ' || (c) > 'x' ? CH_OTHER : lookuptable[(c)-' '] & 0xF)
#define find_next_state(clas, state)   \
            STATE(lookuptable[(clas) * NUMSTATES + (state)] >> 4)
#define get_ptr_arg(x) (void *)get_int_arg(x)
#define get_long_arg(x) (long)get_int_arg(x)
inline int __cdecl get_int_arg(va_list *pargptr)
   {return va_arg(*pargptr, int);}
inline short __cdecl get_short_arg (va_list *pargptr)
   {return va_arg(*pargptr, short);}
inline __int64 get_int64_arg (va_list *pargptr)
   {return va_arg(*pargptr, __int64);}
//void _cfltcvt(DOUBLE*src, char*buf, int ch, int precision, int capexp)
//{}
//void _cropzeros(char*buf) // crop zeros
//{}
//void _forcdecpt(char*) // force decimal point
//{}
#define WRITE_CHAR(ch)         write_char(ch, stream, written, remaind)
#define WRITE_MULTI_CHAR(ch, num)  write_multi_char(ch, num, stream, written, remaind)
#define WRITE_STRING(s, len)   write_string(s, len, stream, written, remaind)
inline void write_char(CHAR ch, PCHAR &stream, int &written, int &remaind)
   {if(remaind>0){*(stream++)=ch;written++;remaind--;}}
inline void write_multi_char(CHAR ch, int num, PCHAR &stream, int &written, int &remaind)
   {while(remaind>0&&num-->0)write_char(ch,stream,written,remaind);}
inline void write_string(PCHAR string, int len, PCHAR &stream, int &written, int &remaind)
   {while(remaind>0&&len-->0)write_char(*(string++),stream,written,remaind);}

int __vsnprintf(PCHAR stream, int remaind,PCHAR format, va_list argptr)
{
   int hexadd;       // offset to add to number to get 'a'..'f'
   CHAR ch;          // character just read
   int flags;        // flag word -- see #defines above for flag values
   enum STATE state; // current state
   enum CHARTYPE chclass; // class of current character
   int radix;        // current conversion radix
   int written;      // characters currently written so far, -1 = IO error
   int fldwidth;     // selected field width -- 0 means default
   int precision;    // selected precision  -- -1 means default
   CHAR prefix[2];   // numeric prefix -- up to two characters
   int prefixlen;    // length of prefix -- 0 means no prefix
   int capexp;       // non-zero = 'E' exponent signifient, zero = 'e'
   int no_output;    // non-zero = prodcue no output for this specifier
   union {
      char *sz;      // pointer text to be printed, not zero terminated
      wchar_t *wz;
   } text;
   
   int textlen;      // length of the text in bytes/wchars to be printed.
                     // textlen is in multibyte or wide chars if _UNICODE
   union {
      char sz[BUFFERSIZE];
   } buffer;
   wchar_t wchar;    // temp wchar_t
   int bufferiswide; // non-zero = buffer contains wide chars already
   
   textlen = 0;      // no text yet
   written = 0;      // no characters written yet
   state = ST_NORMAL;// starting state
   // main loop -- loop while format character exist and no I/O errors
   while ((ch = *format++) !='\0' && written >= 0) {
      chclass = find_char_class(ch);  // find character class
      state = find_next_state(chclass, state); // find next state
      
      // execute code for each state
      switch (state) {
         
      case ST_NORMAL:         
      ;NORMAL_STATE:; /* normal state -- just write character */
         bufferiswide = 0; WRITE_CHAR(ch);
         break;
         
      case ST_PERCENT: /* set default value of conversion parameters */
         prefixlen = fldwidth = no_output = capexp = 0;
         flags = 0;
         precision = -1;
         bufferiswide = 0;   /* default */
         break;
         
      case ST_FLAG: /* set flag based on which flag character */
         switch (ch) {
         case '-': flags |= FL_LEFT;      break; /* left justify */
         case '+': flags |= FL_SIGN;      break; /* force sign indicator */
         case ' ': flags |= FL_SIGNSP;    break; /* force sign or space */
         case '#': flags |= FL_ALTERNATE; break; /* alternate form */
         case '0': flags |= FL_LEADZERO;  break; /* pad with leading zeros */
         }
         break;
         
      case ST_WIDTH: /* update width value */
         if (ch == '*') {
            /* get width from arg list */
            fldwidth = get_int_arg(&argptr);
            if (fldwidth < 0) {
               /* ANSI says neg fld width means '-' flag and pos width */
               flags |= FL_LEFT;
               fldwidth = -fldwidth;
            }
         }
         else {
            /* add digit to current field width */
            fldwidth = fldwidth * 10 + (ch - '0');
         }
         break;
         
      case ST_DOT: /* zero the precision, since dot with no number means 0
                     not default, according to ANSI */
         precision = 0;
         break;
         
      case ST_PRECIS: /* update precison value */
         if (ch == '*') {
            /* get precision from arg list */
            precision = get_int_arg(&argptr);
            if (precision < 0)
               precision = -1; /* neg precision means default */
         }
         else {
            /* add digit to current precision */
            precision = precision * 10 + (ch - '0');
         }
         break;
         
      case ST_SIZE: /* just read a size specifier, set the flags based on it */
         switch (ch) {
         case 'l':
            flags |= FL_LONG;   /* 'l' => long int or wchar_t */
            break;            
         case 'I':  /* In order to handle the I64 size modifier, we depart from
                     * the simple deterministic state machine. The code below
                     * scans */
            if ( (format[0] != '6') || (format[1] != '4') ) {
               state = ST_NORMAL;
               goto NORMAL_STATE;
            }
            format += 2;
            flags |= FL_I64;    /* I64 => __int64 */
            break;            
         case 'h':
            flags |= FL_SHORT;  /* 'h' => short int or char */
            break;            
         case 'w': /* UNDONE: support %wc and %ws for now only for compatibility */
            flags |= FL_WIDECHAR;  /* 'w' => wide character */
            break;            
         }
         break;
         
         case ST_TYPE:
            /* we have finally read the actual type character, so we       */
            /* now format and "print" the output.  We use a big switch     */
            /* statement that sets 'text' to point to the text that should */
            /* be printed, and 'textlen' to the length of this text.       */
            /* Common code later on takes care of justifying it and        */
            /* other miscellaneous chores.  Note that cases share code,    */
            /* in particular, all integer formatting is done in one place. */
            /* Look at those funky goto statements!                        */
            
            switch (ch) {
               
            case 'C':   /* ISO wide character */
               if (!(flags & (FL_SHORT|FL_LONG|FL_WIDECHAR)))
                  flags |= FL_WIDECHAR;   /* ISO std. */
               /* fall into 'c' case */
               
            case 'c': {
               /* print a single character specified by int argument */
               if (flags & (FL_LONG|FL_WIDECHAR)) {
                  wchar = (wchar_t) get_short_arg(&argptr);
                  /* convert to multibyte character */
                  buffer.sz[0] = (wchar&0xff) ? '?':CHAR(wchar);
                  textlen = 1;//wctomb(buffer.sz, wchar);
                  /* check that conversion was successful */
                  //if (textlen < 0) no_output = 1;
               } else {
                  /* format multibyte character */
                  /* this is an extension of ANSI */
                  unsigned short temp;
                  temp = (unsigned short) get_int_arg(&argptr);
                  {
                     buffer.sz[0] = (char) temp;
                     textlen = 1;
                  }
               }
               text.sz = buffer.sz;
                      }
               break;
               
            case 'Z': {
               /* print a Counted String */
               struct _count_string {
                  short Length;
                  short MaximumLength;
                  char *Buffer;
               } *pstr;
               
               pstr = (_count_string*)get_ptr_arg(&argptr);
               if (pstr == NULL || pstr->Buffer == NULL) {
                  /* null ptr passed, use special string */
                  text.sz = __nullstring;
                  textlen = strlen(text.sz);
               } else {
                  if (flags & FL_WIDECHAR) {
                     text.wz = (wchar_t *)pstr->Buffer;
                     textlen = pstr->Length / sizeof(wchar_t);
                     bufferiswide = 1;
                  } else {
                     bufferiswide = 0;
                     text.sz = pstr->Buffer;
                     textlen = pstr->Length;
                  }
               }
                      }
               break;
               
            case 'S':   /* ISO wide character string */
               if (!(flags & (FL_SHORT|FL_LONG|FL_WIDECHAR)))
                  flags |= FL_WIDECHAR;
               
            case 's': {
               /* print a string --                            */
               /* ANSI rules on how much of string to print:   */
               /*   all if precision is default,               */
               /*   min(precision, length) if precision given. */
               /* prints '(null)' if a null string is passed   */
               
               int i;
               char *p;       /* temps */
               wchar_t *pwch;
               
               /* At this point it is tempting to use strlen(), but */
               /* if a precision is specified, we're not allowed to */
               /* scan past there, because there might be no null   */
               /* at all.  Thus, we must do our own scan.           */
               
               i = (precision == -1) ? INT_MAX : precision;
               text.sz = (PCHAR)get_ptr_arg(&argptr);
               
               if (flags & (FL_LONG|FL_WIDECHAR)) {
                  if (text.wz == NULL) /* NULL passed, use special string */
                     text.wz = __wnullstring;
                  bufferiswide = 1;
                  pwch = text.wz;
                  while ( i-- && *pwch )
                     ++pwch;
                  textlen = pwch - text.wz;
                  /* textlen now contains length in wide chars */
               } else {
                  if (text.sz == NULL) /* NULL passed, use special string */
                     text.sz = __nullstring;
                  p = text.sz;
                  while (i-- && *p)
                     ++p;
                  textlen = p - text.sz;    /* length of the string */
               }
                      }
               break;
               
               
            case 'n': {
               /* write count of characters seen so far into */
               /* short/int/long thru ptr read from args */
               
               void *p;        /* temp */
               
               p = get_ptr_arg(&argptr);
               
               /* store chars out into short/long/int depending on flags */
               if (flags & FL_LONG)
                  *(long *)p = written;
               else
                  *(int *)p = written;
               
               no_output = 1;              /* force no output */
                      }
               break;
               
#if 0
            case 'E':
            case 'G':
               capexp = 1;                 /* capitalize exponent */
               ch += 'a' - 'A';    /* convert format char to lower */
               /* DROP THROUGH */
            case 'e':
            case 'f':
            case 'g': {
               /* floating point conversion -- we call cfltcvt routines */
               /* to do the work for us.                                */
               flags |= FL_SIGNED;         /* floating point is signed conversion */
               text.sz = buffer.sz;        /* put result in buffer */
               
               /* compute the precision value */
               if (precision < 0)
                  precision = 6;          /* default precision: 6 */
               else if (precision == 0 && ch == 'g')
                  precision = 1;          /* ANSI specified */
               else if (precision > MAXPRECISION)
                  precision = MAXPRECISION;
               
               if (precision > BUFFERSIZE - CVTBUFSIZE) {
                  precision = BUFFERSIZE - CVTBUFSIZE;
               }
               
               /* do the conversion */
               if (flags & FL_LONGDOUBLE) {
                  //LONGDOUBLE tmp;
                  //tmp=va_arg(argptr, LONGDOUBLE);
                  /* Note: assumes ch is in ASCII range */
                  //_cldcvt(&tmp, text.sz, (char)ch, precision, capexp);
               } else
               {
                  DOUBLE tmp;
                  tmp=va_arg(argptr, DOUBLE);
                  /* Note: assumes ch is in ASCII range */
                  _cfltcvt(&tmp,text.sz, (char)ch, precision, capexp);
               }
               
               /* '#' and precision == 0 means force a decimal point */
               if ((flags & FL_ALTERNATE) && precision == 0)
                  _forcdecpt(text.sz);
               
               /* 'g' format means crop zero unless '#' given */
               if (ch == 'g' && !(flags & FL_ALTERNATE))
                  _cropzeros(text.sz);
               
               /* check if result was negative, save '-' for later */
               /* and point to positive part (this is for '0' padding) */
               if (*text.sz == '-') {
                  flags |= FL_NEGATIVE;
                  ++text.sz;
               }
               
               textlen = strlen(text.sz);     /* compute length of text */
                      }
               break;
#endif
               
            case 'd':
            case 'i':
               /* signed decimal output */
               flags |= FL_SIGNED;
               radix = 10;
               goto COMMON_INT;
               
            case 'u':
               radix = 10;
               goto COMMON_INT;
               
            case 'p':
               /* write a pointer -- this is like an integer or long */
               /* except we force precision to pad with zeros and */
               /* output in big hex. */
               
               precision = 2 * sizeof(void *);     /* number of hex digits needed */
               /* DROP THROUGH to hex formatting */
               
            case 'X':
               /* unsigned upper hex output */
               hexadd = 'A' - '9' - 1;     /* set hexadd for uppercase hex */
               goto COMMON_HEX;
               
            case 'x':
               /* unsigned lower hex output */
               hexadd = 'a' - '9' - 1;     /* set hexadd for lowercase hex */
               /* DROP THROUGH TO COMMON_HEX */
               
            ;COMMON_HEX:;
               radix = 16;
               if (flags & FL_ALTERNATE) {
                  /* alternate form means '0x' prefix */
                  prefix[0] = '0';
                  prefix[1] = CHAR('x' - 'a' + '9' + 1 + hexadd);  /* 'x' or 'X' */
                  prefixlen = 2;
               }
               goto COMMON_INT;
               
            case 'o':
               /* unsigned octal output */
               radix = 8;
               if (flags & FL_ALTERNATE) {
                  /* alternate form means force a leading 0 */
                  flags |= FL_FORCEOCTAL;
               }
               /* DROP THROUGH to COMMON_INT */
               
            ;COMMON_INT:;
               {
                  /* This is the general integer formatting routine. */
                  /* Basically, we get an argument, make it positive */
                  /* if necessary, and convert it according to the */
                  /* correct radix, setting text and textlen */
                  /* appropriately. */
            
                  unsigned __int64 number;    /* number to convert */
                  int digit;              /* ascii value of digit */
                  __int64 l;              /* temp long value */
            
                  /* 1. read argument into l, sign extend as needed */
                  if (flags & FL_I64)
                     l = get_int64_arg(&argptr);
                  else {
                     if (flags & FL_SHORT) {
                        if (flags & FL_SIGNED)
                           l = (short) get_int_arg(&argptr); /* sign extend */
                        else
                           l = (unsigned short) get_int_arg(&argptr);    /* zero-extend*/
                     } else
                     {
                        if (flags & FL_SIGNED)
                           l = get_int_arg(&argptr); /* sign extend */
                        else
                           l = (unsigned int) get_int_arg(&argptr);    /* zero-extend*/
                     }
                  }
               
                  /* 2. check for negative; copy into number */
                  if ( (flags & FL_SIGNED) && l < 0) {
                     number = -l;
                     flags |= FL_NEGATIVE;   /* remember negative sign */
                  } else {
                     number = l;
                  }
               
                  if ( (flags & FL_I64) == 0 ) {
                  /*
                  * Unless printing a full 64-bit value, insure values
                  * here are not in cananical longword format to prevent
                  * the sign extended upper 32-bits from being printed.
                     */
                     number &= 0xffffffff;
                  }
               
                  /* 3. check precision value for default; non-default */
                  /*    turns off 0 flag, according to ANSI. */
                  if (precision < 0)
                     precision = 1;  /* default precision */
                  else {
                     flags &= ~FL_LEADZERO;
                     if (precision > MAXPRECISION)
                        precision = MAXPRECISION;
                  }
               
                  /* 4. Check if data is 0; if so, turn off hex prefix */
                  if (number == 0)
                     prefixlen = 0;
               
                  /* 5. Convert data to ASCII -- note if precision is zero */
                  /*    and number is zero, we get no digits at all.       */
               
                  text.sz = &buffer.sz[BUFFERSIZE-1];    /* last digit at end of buffer */
               
                  while (precision-- > 0 || number != 0) {
                     digit = (int)(number % radix) + '0';
                     number /= radix;                /* reduce number */
                     if (digit > '9') {
                        /* a hex digit, make it a letter */
                        digit += hexadd;
                     }
                     *text.sz-- = (char)digit;       /* store the digit */
                  }
               
                  textlen = (char *)&buffer.sz[BUFFERSIZE-1] - text.sz; /* compute length of number */
                  ++text.sz;          /* text points to first digit now */
               
               
                  /* 6. Force a leading zero if FORCEOCTAL flag set */
                  if ((flags & FL_FORCEOCTAL) && (text.sz[0] != '0' || textlen == 0)) {
                     *--text.sz = '0';
                     ++textlen;      /* add a zero */
                  }
               }
               break;
         } // switch(ch)
         
         /* At this point, we have done the specific conversion, and */
         /* 'text' points to text to print; 'textlen' is length.  Now we */
         /* justify it, put on prefixes, leading zeros, and then */
         /* print it. */
         
         if (!no_output) {
            int padding;    /* amount of padding, negative means zero */
            
            if (flags & FL_SIGNED) {
               if (flags & FL_NEGATIVE) {
                  /* prefix is a '-' */
                  prefix[0] = '-';
                  prefixlen = 1;
               }
               else if (flags & FL_SIGN) {
                  /* prefix is '+' */
                  prefix[0] = '+';
                  prefixlen = 1;
               }
               else if (flags & FL_SIGNSP) {
                  /* prefix is ' ' */
                  prefix[0] = ' ';
                  prefixlen = 1;
               }
            }
            
            /* calculate amount of padding -- might be negative, */
            /* but this will just mean zero */
            padding = fldwidth - textlen - prefixlen;
            
            /* put out the padding, prefix, and text, in the correct order */
            
            if (!(flags & (FL_LEFT | FL_LEADZERO))) {
               /* pad on left with blanks */
               WRITE_MULTI_CHAR(' ', padding);
            }
            
            /* write prefix */
            WRITE_STRING(prefix, prefixlen);
            
            if ((flags & FL_LEADZERO) && !(flags & FL_LEFT)) {
               /* write leading zeros */
               WRITE_MULTI_CHAR('0', padding);
            }
            
            /* write text */
            if (bufferiswide && (textlen > 0)) {
               wchar_t *p;
               int retval, count;
               char buffer[MB_LEN_MAX+1];
               
               p = text.wz;
               count = textlen;
               while (count--) {
                  buffer[0] = (*p&0xff) ? '?':CHAR(*p);
                  p++;
                  retval = 1;//wctomb(buffer, *p++);
                  //if (retval <= 0) break;
                  WRITE_STRING(buffer, retval);
               }
            } else {
               WRITE_STRING(text.sz, textlen);
            }
            
            if (flags & FL_LEFT) {
               /* pad on right with blanks */
               WRITE_MULTI_CHAR(' ', padding);
            }
            
            /* we're done! */
         }
         
         break;
        }
    }
    return written;        /* return value = number of characters written */
}
int __snprintf(PCHAR stream, int remaind,PCHAR format, ...)
{
   int ret;
   va_list arglist;
   va_start( arglist, format );
   ret = __vsnprintf( stream, remaind, format, arglist );
   va_end( arglist );
   return ret;
}
inline void logg(PCHAR text,...)
{
   CFile f;
   f.Open("c:\\CTaxiCipher.log",CFile::kCreateIfFlag);
   if( f.IsOpened() ) {
      CHAR cr[]="\r\n";
      PGPUInt64 l;
#if PGP_EXCEPTIONS
      CHAR buf[1025]="AppTx - ";
      unsigned int i=7;
      l = f.GetLength();
#else
      CHAR buf[1025]="SysTx - ";
      unsigned int i=7;
      f.GetLength(l);
#endif
      va_list arglist;
      va_start( arglist, text );
      i += __vsnprintf( buf+i, sizeof(buf)-i, text, arglist );
      va_end( arglist );
      f.Write(buf,l,i);
      f.Write(cr,l+i,2);
      f.Close();
   }
}
#define LOGG1(a) logg(a)
#define LOGG2(a,b) logg(a,b)
#define LOGG3(a,b,c) logg(a,b,c)
#define LOGG4(a,b,c,d) logg(a,b,c,d)
#define LOGG5(a,b,c,d,e) logg(a,b,c,d,e)
#define LOGG6(a,b,c,d,e,f) logg(a,b,c,d,e,f)

#else

#define LOGG1(a)
#define LOGG2(a,b)
#define LOGG3(a,b,c)
#define LOGG4(a,b,c,d)
#define LOGG5(a,b,c,d,e)
#define LOGG6(a,b,c,d,e,f)

#endif









CTaxiCipher::CTaxiCipher(PGPdiskEncryptionAlgorithm algorithm)
	: CCipher(algorithm), mIsKeyAttached(FALSE), mPCurKeyInfo(NULL)
{
   mCFBfunc = TRUE;
	pgpAssert(algorithm == kPGPdiskTaxiCr0Algorithm);
   LOGG1( "CTaxiCipher()");
#if !PGP_EXCEPTIONS
	if (Status().IsntError())
		Status() = CCipher::Status();

	if (Status().IsntError())
		Status() = mKeyInfo1.Status();

	if (Status().IsntError())
		Status() = mKeyInfo2.Status();
#endif	// !PGP_EXCEPTIONS
}

CTaxiCipher::~CTaxiCipher()
{
   LOGG1( "~CTaxiCipher()");
}

SMART_ERROR 
CTaxiCipher::Validate() const
{
	SMART_ERROR_DECLARE
	if (!IsKeyAttached())
#if PGP_EXCEPTIONS
		THROW_PGPERROR(kPGPError_BadParams);
#else	// !PGP_EXCEPTIONS
		error.pgpErr = kPGPError_BadParams;
#endif	// PGP_EXCEPTIONS
   LOGG1( "Validate()");
	SMART_ERROR_RETURN
}

void 
CTaxiCipher::AttachKey(
	const Crypto::SymmetricKey&		key, 
	const Crypto::PassphraseSalt&	salt)
{
   LOGG3( "AttachKey( 0x%016I64x, 0x%016I64x )", *(__int64*)key.bytes, *(__int64*)salt.bytes);
	mKeyInfo1.Wipe();
	mKeyInfo2.Wipe();

	mKeyInfo1->key	= key;
	mKeyInfo1->salt	= salt;

	mKeyInfo1->crypt.InitCrypt((char*)mKeyInfo1->key.bytes,*(__int64*)mKeyInfo1->salt.bytes);

   // Setup key 2.
	*mKeyInfo2 = *mKeyInfo1;
	mKeyInfo2.FlipBytes();

	mTrueIfUsingKey1 = TRUE;
	mPCurKeyInfo = mKeyInfo1.Get();

	mIsKeyAttached = TRUE;
}

void 
CTaxiCipher::FlipKeyBytes()
{
	pgpAssert(IsKeyAttached());

   LOGG2( "FlipKeyBytes(%d)", mTrueIfUsingKey1);
	mKeyInfo1.FlipBytes();
	mKeyInfo2.FlipBytes();

	if (mTrueIfUsingKey1)
	{
		mPCurKeyInfo = mKeyInfo2.Get();
		mTrueIfUsingKey1 = FALSE;
	}
	else
	{
		mPCurKeyInfo = mKeyInfo1.Get();
		mTrueIfUsingKey1 = TRUE;
	}
}

void 
CTaxiCipher::Encrypt(const void *in, void *out, PGPUInt32 numBlocks) const
{
	pgpAssert(IsKeyAttached());
	pgpAssertAddrValid(in, VoidAlign);
	pgpAssertAddrValid(out, VoidAlign);
   LOGG4( "Encrypt( 0x%08x, 0x%08x, %d)", in, out, numBlocks);

	PGPByte	*dataIn    = static_cast<PGPByte *>(const_cast<void *>(in));
	PGPByte	*dataOut = static_cast<PGPByte *>(out);
	mPCurKeyInfo->crypt.CryptData( dataIn, dataOut, numBlocks*NumEncryptBytes(), -2 );
}

void 
CTaxiCipher::Decrypt(const void *in, void *out, PGPUInt32 numBlocks) const
{
	pgpAssert(IsKeyAttached());
	pgpAssertAddrValid(in, VoidAlign);
	pgpAssertAddrValid(out, VoidAlign);
   LOGG4( "Decrypt( 0x%08x, 0x%08x, %d)", in, out, numBlocks);

	PGPByte	*dataIn    = static_cast<PGPUInt8 *>(const_cast<void *>(in));
	PGPByte	*dataOut = static_cast<PGPUInt8 *>(out);
	mPCurKeyInfo->crypt.CryptData( dataIn, dataOut, numBlocks*NumDecryptBytes(), -2 );
}

SMART_ERROR
CTaxiCipher::EncryptCFB(PGPUInt64 startBlockIndex, PGPUInt32 numBlocks,
                        const void *inBlocks, void *outBlocks) const
{
	SMART_ERROR_DECLARE
   LOGG5( "EncryptCFB( 0x%016I64x, %d, 0x%08x, 0x%08x)",
      startBlockIndex, numBlocks, inBlocks, outBlocks);

	mPCurKeyInfo->crypt.CryptData(
		(unsigned char*)inBlocks, (unsigned char*)outBlocks,
		numBlocks*Crypto::kCipherBlockSize,
		startBlockIndex*Crypto::kCipherBlockSize/NumEncryptBytes());
	SMART_ERROR_RETURN
}

SMART_ERROR
CTaxiCipher::DecryptCFB(PGPUInt64 startBlockIndex, PGPUInt32 numBlocks,
                        const void *inBlocks, void *outBlocks) const
{
	SMART_ERROR_DECLARE
   LOGG5( "DecryptCFB( 0x%016I64x, %d, 0x%08x, 0x%08x)",
      startBlockIndex, numBlocks, inBlocks, outBlocks);

	mPCurKeyInfo->crypt.CryptData(
		(unsigned char*)inBlocks, (unsigned char*)outBlocks,
		numBlocks*Crypto::kCipherBlockSize,
		startBlockIndex*Crypto::kCipherBlockSize/NumDecryptBytes());
	SMART_ERROR_RETURN
}


void 
CTaxiCipher::EncryptCFBdbl(PGPUInt32 ivs[],const PGPUInt32*	src,
                           PGPUInt32*dest,PGPUInt32 len) const
{
   LOGG1( "EncryptCFBdbl()");
}

void 
CTaxiCipher::DecryptCFBdbl(PGPUInt32 ivs[],const PGPUInt32*	src,
                           PGPUInt32*dest,PGPUInt32 len) const
{
   LOGG1( "DecryptCFBdbl()");
}

SMART_ERROR 
CTaxiCipher::ExportCipher(void *buffer, PGPUInt32 sizeBuffer) const
{
	pgpAssert(IsKeyAttached());
	pgpAssertAddrValid(buffer, VoidAlign);

	SMART_ERROR_DECLARE
   LOGG1( "ExportCipher()");

	if (sizeBuffer < SizeExportedCipher())
#if PGP_EXCEPTIONS
		THROW_PGPERROR(kPGPError_BufferTooSmall);
#else	// !PGP_EXCEPTIONS
		error.pgpErr = kPGPError_BufferTooSmall;

	if (error.IsntError())
#endif	// PGP_EXCEPTIONS
	{
		ExportedCipher	*pEC	= static_cast<ExportedCipher *>(buffer);

		pEC->key = mPCurKeyInfo->key;
		pEC->salt = mPCurKeyInfo->salt;
	}
	SMART_ERROR_RETURN
}

SMART_ERROR 
CTaxiCipher::ImportCipher(const void *buffer, PGPUInt32 sizeBuffer)
{
	pgpAssert(!IsKeyAttached());
	pgpAssertAddrValid(buffer, VoidAlign);

	SMART_ERROR_DECLARE
   LOGG1( "ImportCipher()");

	if (sizeBuffer < SizeExportedCipher())
#if PGP_EXCEPTIONS
		THROW_PGPERROR(kPGPError_BufferTooSmall);
#else	// !PGP_EXCEPTIONS
		error.pgpErr = kPGPError_BufferTooSmall;

	if (error.IsntError())
#endif	// PGP_EXCEPTIONS

	{
		const ExportedCipher	*pEC	= 
			static_cast<const ExportedCipher *>(buffer);

		AttachKey(pEC->key, pEC->salt);
	}
	SMART_ERROR_RETURN
}
