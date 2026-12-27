// crp.cpp : Defines the entry point for the console application.
//
#include <windows.h>
#include <tchar.h>
#include <stdio.h>
#include <time.h>

//#define _TRACE_

typedef __int64 unsigned __uint64;
#if !defined(_M_X64) && defined(WIN32)
#define ASMCODE
#endif

#include "TaxiCrp.h"
#include "resource.h"

HMODULE module;
TCHAR *password=0;
TCHAR pwDlg[60];
int code=0;
int presetcode=0,renamefile=1;
//////////////////////////////////////////////////////////////////////////////
struct File {
   HANDLE hFile;
   File():hFile(INVALID_HANDLE_VALUE) {};
   operator HANDLE() { return hFile; }
   File &operator=(HANDLE h) { if(hFile!=INVALID_HANDLE_VALUE) CloseHandle(hFile); hFile = h; return *this; }
   ~File() { if(hFile!=INVALID_HANDLE_VALUE) CloseHandle(hFile); hFile=INVALID_HANDLE_VALUE; }
};
//////////////////////////////////////////////////////////////////////////////
struct Mem {
   char *p;
   DWORD size;
   ~Mem() { if( p ) delete p; p=0; size=0; }
   Mem():size(0),p(0) {}
   Mem(DWORD size_) : size(size_),p(0) { if( size ) p = new char[size+8]; if( !p ) size=0; }
   Mem(TCHAR*filename):size(0),p(0) {
	   File file;
	   file = CreateFile(filename,GENERIC_READ,FILE_SHARE_READ,NULL,OPEN_EXISTING,FILE_ATTRIBUTE_NORMAL,0);
	   if ( file == INVALID_HANDLE_VALUE )
		   return;
      DWORD fSizeLo;
      fSizeLo = GetFileSize(file,NULL);
      if( fSizeLo == INVALID_FILE_SIZE )
		   return;
      size = fSizeLo;
      p = new char[size+8];
      if( !p ) {
         size = 0;
		   return;
      }
      DWORD sizeR;
      if( !ReadFile(file,p,fSizeLo,&sizeR,NULL) || sizeR != fSizeLo ) {
         delete p;
         p = 0;
         size = 0;
		   return;
      }
   }
   int Write(TCHAR*filename) {
	   File file;
	   file = CreateFile(filename,GENERIC_WRITE,0,NULL,CREATE_ALWAYS,FILE_ATTRIBUTE_NORMAL,0);
	   if ( file == INVALID_HANDLE_VALUE )
		   return 0;
      DWORD sizeR;
      if( !WriteFile(file,p,size,&sizeR,NULL) || sizeR != size ) {
		   return 0;
      }
      return 1;
   }
   void alloc(DWORD size_) { if( p ) delete p; p=0; size=size_; if( size ) p = new char[size+8]; }
   operator unsigned char*() { return (unsigned char*)p; }
};
//////////////////////////////////////////////////////////////////////////////
INT_PTR CALLBACK DlgProc(HWND  hDlg,UINT  uMsg,WPARAM  wParam,LPARAM  lParam)
{
   static bool hide=1;
   int id,not,idc_edit=hide?IDC_EDIT1:IDC_EDIT2;
   HWND ed;

   switch(uMsg) {
	   case WM_INITDIALOG:
         hide=1;
         SendDlgItemMessage(hDlg,IDC_CHECK1, BM_SETCHECK,hide, 0L);
         ShowWindow(GetDlgItem(hDlg,IDC_EDIT2), SW_HIDE);
         return 1;
      case WM_COMMAND :
         id = LOWORD(wParam);
         not = HIWORD(wParam);
			switch(id) {
            case IDC_CHECK1:
               {
                  TCHAR pwd[60];
                  ed = GetDlgItem(hDlg,idc_edit);
                  SendDlgItemMessage(hDlg,idc_edit, WM_GETTEXT,60,(LPARAM)pwd);
                  ShowWindow(ed, SW_HIDE);
                  hide = !hide;
                  idc_edit=hide?IDC_EDIT1:IDC_EDIT2;
                  ed = GetDlgItem(hDlg,idc_edit);
                  SendDlgItemMessage(hDlg,idc_edit, WM_SETTEXT,0,(LPARAM)pwd);
                  ShowWindow(ed, SW_SHOW);
                  }
               return 1;
            case IDOK:
               SendDlgItemMessage(hDlg,idc_edit, WM_GETTEXT,60,(LPARAM)pwDlg);
            case IDCANCEL:
               EndDialog(hDlg,id);
               return 1;
         }
         break;
   }
   return 0;
}
//////////////////////////////////////////////////////////////////////////////
int CryptFile(Mem &m1,LPTSTR outputfilename)
{
   union {
      __int64 rp;
      short randPass[4];
   };
   rp = 0x456789abe82a5375ll;
   if( presetcode ) {
      randPass[1] = code;
      randPass[2] = code>>16;
   }
   if( !password ) {
      if( DialogBox(module,(LPCTSTR)IDD_DIALOG1,0,DlgProc)==IDOK ) password=pwDlg;
      else return 0;
   }
   unsigned char pw[60]={
      0x50,0xfc,0x78,0x7c,0x6e,0xbc,0x4f,0x20, 0x61,0x66,0x2b,0xc8,0x9c,0x0f,0x46,0x05,
      0xce,0xc3,0x9a,0x41,0xf6,0x9e,0x24,0x67, 0xd6,0x58,0xc8,0x5f,0x23,0xd6,0xbb,0x4e,
      0xe4,0xe8,0x79,0x7c,0x47,0x08,0xe7,0x61, 0xf4,0xd9,0x5b,0x08,0x33,0xc3,0x40,0x39,
      0x2b,0x7d,0x06,0x8f,0x2c,0xd0,0xd2,0x37, 0x5c,0x5c,0x45,0x00 };
   if( password && *password ) {
#ifdef  UNICODE
      WideCharToMultiByte(CP_ACP,WC_DEFAULTCHAR,password,-1,(LPSTR)pw,sizeof(pw),0,0);
#else
      memcpy(pw,password,min(strlen(password),sizeof(pw)));
#endif

   }
   TaxiCrp data;
   data.InitCrypt((char*)pw,rp);
   TCHAR fn[300];
#ifdef _TRACE_
   char*sep="||||||||";
   Mem m2(sizeof(data)+sizeof(code)+sizeof(pw)+8+8);
   memcpy(m2,&data,sizeof(data));
   memcpy(m2+sizeof(data),sep,8);
   memcpy(m2+sizeof(data)+8,&code,sizeof(code));
   memcpy(m2+sizeof(data)+sizeof(code)+8,sep,8);
   memcpy(m2+sizeof(data)+sizeof(code)+8+8,pw,sizeof(pw));
   #if defined(_MSC_VER) && (_MSC_VER >= 1400)
      _stprintf_s(fn,TEXT("data_%08X.key"),code);
   #else
      _stprintf(fn,TEXT("data_%08X.key"),code);
   #endif
   m2.Write(fn);
#endif
   data.CryptData(m1,m1,m1.size,0xf00f00f00f00f00fll);
#ifdef _TRACE_
   memcpy(&data,m2,sizeof(data));
   m2.alloc(m1.size);
   memset(m2,0x55,m2.size);
   data.CryptData(m2,m2,m2.size,0xf00f00f00f00f00fll);
   m2.Write(TEXT("kulcs.key"));
   m2.alloc(0);
#endif

   memset(pw,0,sizeof(pw));
   rp=0;
   data.InitCrypt((char*)pw,rp); // wipe crypting key

   if( !outputfilename )
      outputfilename = TEXT("crypt_output");
   if( renamefile ) {
#if defined(_MSC_VER) && (_MSC_VER >= 1400)
      _stprintf_s(fn,TEXT("%s_%08X.crp"),outputfilename,code);
#else
      _stprintf(fn,TEXT("%s_%08X.crp"),outputfilename,code);
#endif
      outputfilename = fn;
   }
   return m1.Write(outputfilename);
}
//////////////////////////////////////////////////////////////////////////////
int Hex(int c)
{
   c-='0';
   if( c > 9 ) {
      c-='A'-'0'-10;
      if( c > 15 ) {
         c-='a'-'A';
      }
   }
   return c;
}
//////////////////////////////////////////////////////////////////////////////
int ProcessFile(LPTSTR inputfilename, LPTSTR outputfilename)
{
   Mem m1(inputfilename);
   if( !m1 ) {
		_tprintf(TEXT("File %s can not read!\n"),inputfilename);
      return 2;
   }
   LPTSTR p;
   int len = (int)_tcslen(inputfilename);
   if( len>4 && !_tcsicmp(inputfilename+len-4,TEXT(".crp")) ) { // need decrypt
      renamefile = 0;
      if( presetcode ) {
         if( !outputfilename ) {
            outputfilename = inputfilename;
            outputfilename[len-4] = 0;
         }
         return CryptFile(m1,outputfilename);
      }
      if( len>13 && !_tcsicmp(inputfilename+len-4,TEXT(".crp")) &&
               *(p=inputfilename+len-13)=='_' &&
               isxdigit(*++p) &&
               isxdigit(*++p) &&
               isxdigit(*++p) &&
               isxdigit(*++p) &&
               isxdigit(*++p) &&
               isxdigit(*++p) &&
               isxdigit(*++p) &&
               isxdigit(*++p) ) {
         p=inputfilename+len-12;
         code = Hex(*p++);
         code = (code<<4) + Hex(*p++);
         code = (code<<4) + Hex(*p++);
         code = (code<<4) + Hex(*p++);
         code = (code<<4) + Hex(*p++);
         code = (code<<4) + Hex(*p++);
         code = (code<<4) + Hex(*p++);
         code = (code<<4) + Hex(*p);
         presetcode=1;
         if( !outputfilename ) {
            outputfilename = inputfilename;
            outputfilename[len-13] = 0;
         }
         return CryptFile(m1,outputfilename);
      }
      if( !outputfilename ) {
         outputfilename = inputfilename;
         outputfilename[len-4] = 0;
      }
      return CryptFile(m1,outputfilename);
   }
   // need encrypt
   if( !outputfilename )
      outputfilename = inputfilename;
   if( !presetcode ) {
      renamefile = 1;
      time_t s = time( NULL );
      s |= s>>32;
      for( p=inputfilename; *p; p++) s += *p;
      for( p=outputfilename; *p; p++) s += *p;
      srand( (int)s );
      code = (rand()<<17) + (rand()<<2) + rand() + (int)s;
      presetcode=1;
   }
   return CryptFile(m1,outputfilename);
}
//////////////////////////////////////////////////////////////////////////////
int _tmain(int argc, TCHAR* argv[])
{
   module = GetModuleHandle(argv[0]);
   LPTSTR inputfilename=NULL;
   LPTSTR outputfilename=NULL;
   int i,j=0;

	for(i=1; i < argc; i++ ) {
		if ( (argv[i][0] == '-') || (argv[i][0] == '/') ) {
			if ( toupper(argv[i][1]) == 'R' ) {
            renamefile = 0;
			}
			else if ( toupper(argv[i][1]) == 'P' ) {
            password = argv[i]+2;
			}
			else if ( toupper(argv[i][1]) == 'N' ) {
            LPTSTR p=argv[i]+2;
            code = 0;
            while( isxdigit(*p) )
               code = (code<<4) + Hex(*p++);
            presetcode=1;
			}
         else j=3;
		}
      else {
         if( j==0 )
            inputfilename = argv[i];
         else if( j==1 )
            outputfilename = argv[i];
          j++;
		}
	}

	if ( !inputfilename || j>2 ){
		if( j>2 ) printf( "Bad arguments\n" );
   	for(i=1; i < argc; i++ ) {
   		printf( "   %d. arg: %s\n", i, argv[i] );
      }
		printf(
"\nCRP - encrypt or decrypt files\n"
"Copyright - 2008 Ferenc Takacs\n"
"Symmetric crypting with 32 bits granulate,\n"
"pseudo random key with pseudo random length,\n"
"key length minimum cc. 10^33, maximum cc. 10^37 bytes.\n"
"Key generated from max 64 character password, and a 32 bits random seed code.\n"
"Seed code may be public, purpose the various crypted file with same password.\n"
"    Syntax:\n"
"CRP [switch]... inputfilename [switch]... [outputfilename] [switch]...\n"
"    Switch:\n"
"    /P                No password\n"
"    /Ppassword        Set password (Get password from dialog, if /P omited)\n"
"    \"/Ppass word\"     if password contain space\n"
"    \"/Ppass\"\" word\"   if password contain space and a \" mark\n"
"    /Nhexaseedcode  at decrypt this number can be found in input filename\n"
"                      and encrypt take a random number if switch omited.\n"
"                      In this case this number writed to output file name.\n"
"    /R                not renames output file at encrypt (only with /N switch\n"
"                      and decrypt must with same /N switch).\n"
"Get password with dialog if /P switch omitted.\n"
"\n"
"Samples:\n"
"   CRP myfile /N12345678 /Pmypass /R\n"
"             (either encrypt or decryt to origin name 'myfile')\n"
"   CRP myfile.ext /Nfedcba98 /Pmypass\n"
"             (encrypt myfile.ext to myfile.ext_FEDCBA98.crp)\n"
"   CRP myfile.ext_FEDCBA98.crp /Pmypass\n"
"             (decrypt myfile.ext_FEDCBA98.crp to myfile.ext)\n"
"\n"
         );
		return 1;
	}
	return ProcessFile(inputfilename,outputfilename);
}
//////////////////////////////////////////////////////////////////////////////

