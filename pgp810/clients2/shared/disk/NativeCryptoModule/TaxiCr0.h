#ifndef _TAXICR0_H_
#define _TAXICR0_H_

#if !defined(_M_X64)
#define ASMCODE
#endif

#pragma pack(push,1)

#ifdef ASMCODE

inline unsigned char __fastcall ror(unsigned char  c){__asm{ror c,1}return c;}
inline char __fastcall ror(char  c,unsigned char i){__asm{mov cl,i}__asm{ror c,cl}return c;}
//inline short __fastcall ror(short c,unsigned char i){__asm{mov cl,i}__asm{ror c,cl}return c;}
inline unsigned int __fastcall ror(unsigned int c,unsigned char i){__asm{mov cl,i}__asm{ror c,cl}return c;}
inline unsigned int __fastcall ror(unsigned int c){__asm{ror c,1}return c;}

inline char __fastcall rol(char  c){__asm{rol c,1}return c;}
inline char __fastcall rol(char  c,unsigned char i){__asm{mov cl,i}__asm{rol c,cl}return c;}
inline unsigned int __fastcall rol(unsigned int c,unsigned char i){__asm{mov cl,i}__asm{rol c,cl}return c;}

#pragma warning( push )
#pragma warning( disable : 4035 )
inline unsigned __int64 __fastcall shl(unsigned __int64 k,unsigned char i){
   __asm{mov eax,dword ptr[k]}__asm{mov edx,dword ptr[k+4]}__asm{mov cl,i}__asm{shld edx,eax,cl}__asm{shl eax,cl}
}
#pragma warning( pop )

#else

inline char  ror(char  c,unsigned char i=1){i&=7; return ((unsigned  char)c>>i) | (c<<((-i)&7)); }
inline unsigned char ror(unsigned char  c,unsigned char i=1){i&=7; return (c>>i) | (c<<((-i)&7)); }
//inline short ror(short c,unsigned char i=1){i&=15;return ((unsigned short)c>>i) | (c<<((-i)&15));}
inline unsigned int ror(unsigned int   c,unsigned char i=1){i&=31;return (c>>i) | (c<<((-i)&31));}

inline char rol(char  c,unsigned char i=1){i&=7; return (c<<i) | ((unsigned  char)c>>((-i)&7)); }
inline unsigned char rol(unsigned char  c,unsigned char i=1){i&=7; return (c<<i) | (c>>((-i)&7)); }
inline unsigned int rol(unsigned int c,unsigned char i=1){i&=31; return (c<<i) | (c>>((-i)&31)); }

inline unsigned __int64 shl(unsigned __int64 k,unsigned char i){ return k<<(i&63); }

inline void bswap(unsigned int &d){
    unsigned char *c = &(unsigned char &)d;
    union {unsigned char t[4];unsigned int i;};
    i=d;
    c[0]=t[3];
    c[1]=t[2];
    c[2]=t[1];
    c[3]=t[0];
}
#endif

// oneway pseudo random generator
inline void TaxiCr0_NextRand(unsigned __int64 &RandPass, unsigned __int64 k=0)
{
#ifdef ASMCODE
   __asm {
      mov   ecx,RandPass
      mov   edi,17
      bbb:;
      dec   edi
      je    qqq
         push  edi
         xor   edi,edi
         xor   ebx,ebx
         mov   eax, 0x6543543b   ;// multiplier low32
         mul   dword ptr [ecx]   ;// RandPass low32
         push  eax               ;// res0
         mov   esi,edx           ;// res1
         mov   eax, 0x35464725   ;// multiplier high32
         mul   dword ptr [ecx]   ;// RandPass low32
         add   esi,eax           ;// res1
         adc   edi,edx           ;// res2
         mov   eax, 0x35464725   ;// multiplier high32
         mul   dword ptr [ecx]+4 ;// RandPass high32
         add   edi,eax           ;// res2
         adc   ebx,edx           ;// res3
         mov   eax, 0x6543543b   ;// multiplier low32
         mul   dword ptr [ecx]+4 ;// RandPass high32
         add   esi,eax           ;// res1
         adc   edi,edx           ;// res2
         adc   ebx,0             ;// res3
         pop   eax               ;// res0
         add   eax, 0x5a36c371   ;// res0 += addable low32
         adc   esi, 0xa24a24a3   ;// res1 += addable high32
         adc   edi,0             ;// res2
         adc   ebx,0             ;// res3
         add   eax,dword ptr [k] ;// res0 += k low32
         adc   esi,dword ptr [k+4];//res1 += k high32
         adc   edi,0             ;// res2
         adc   ebx,0             ;// res3
         add   eax,edi           ;// add res high64 to res low64 (result is not invertable)
         adc   esi,ebx
         mov   dword ptr [ecx]+4,esi;// store RandPass high32
         or    esi,eax
         jne   ccc
            inc   eax            ;// zero inhibited
         ccc:;
         mov   dword ptr [ecx],eax ;// store RandPass low32
         pop   edi
      jmp   bbb
      qqq:;
   }
#else
    union {
        unsigned __int64 d;
        struct{unsigned int s0,s1;};
    } src,mul,add,kkk,rr0,rr1,rr2,rr3;
    union {
        struct{unsigned __int64 d0,d2;};
        struct{unsigned int s0,s1,s2,s3;};
        struct{unsigned int s0;unsigned __int64 d1;};
    } res;
    add.d = 0xa24a24a35a36c371;
    mul.d = 0x354647256543543b;
    src.d = RandPass;
    kkk.d = k;
    for(int i=0; i<16; i++) {
        rr0.d = (unsigned __int64)src.s0 * mul.s0;
        rr1.d = (unsigned __int64)src.s0 * mul.s1;
        rr2.d = (unsigned __int64)src.s1 * mul.s0;
        rr3.d = (unsigned __int64)src.s1 * mul.s1;
        res.d2 = 0;
        res.d0 = (unsigned __int64)rr0.s0 + add.s0 + kkk.s0;
        res.d1 += (unsigned __int64)rr0.s1 + add.s1 + kkk.s1 + rr1.s0 + rr2.s0;
        res.d2 += (unsigned __int64)rr1.s1 + rr2.s1 + rr3.s0;
        res.s3 += rr3.s1;
        res.d0 += res.d2;
        if( !res.d0 ) res.d0 = 1 ;
        src.d = res.d0;
    }
    RandPass = src.d;
#endif
}

// 2 3 5 7 11 13 17 19 23 29 31 37 41 43 47 53 59 61 67 71 73 79 // the small primes
const unsigned char prime_0  =  83; // usable primes
const unsigned char prime_1  =  89;
const unsigned char prime_2  =  97;
const unsigned char prime_3  = 101;
const unsigned char prime_4  = 103;
const unsigned char prime_5  = 107;
const unsigned char prime_6  = 109;
const unsigned char prime_7  = 113;
const unsigned char prime_8  = 127;
const unsigned char prime_9  = 131;
const unsigned char prime_10 = 137;
const unsigned char prime_11 = 139;
const unsigned char prime_12 = 149;
const unsigned char prime_13 = 151;
const unsigned char prime_14 = 157;
const unsigned char prime_15 = 163;
const unsigned char prime_16 = 167;
const unsigned char prime_17 = 173;
const unsigned char prime_18 = 179;
const unsigned char prime_19 = 181;
const unsigned char prime_20 = 191;
const unsigned char prime_21 = 193;
const unsigned char prime_22 = 197;
const unsigned char prime_23 = 199;
const unsigned char prime_24 = 211;
const unsigned char prime_25 = 223;
const unsigned char prime_26 = 227;
const unsigned char prime_27 = 229;
const unsigned char prime_28 = 233;
const unsigned char prime_29 = 239;
const unsigned char prime_30 = 241;
const unsigned char prime_31 = 251; // all primes less than 255

const unsigned int TaxiCr0_KeySize = 64;

const unsigned char TaxiCr0_prime[32] = {
   prime_0 ,prime_1 ,prime_2 ,prime_3 ,prime_4 ,prime_5 ,prime_6 ,prime_7 ,
   prime_8 ,prime_9 ,prime_10,prime_11,prime_12,prime_13,prime_14,prime_15,
   prime_16,prime_17,prime_18,prime_19,prime_20,prime_21,prime_22,prime_23,
   prime_24,prime_25,prime_26,prime_27,prime_28,prime_29,prime_30,prime_31
};

struct TaxiCr0_CNT {
   unsigned char counter, prime;
   unsigned short key_index; // in PrimeKey
};
///////////////////////////////////////////////////////////////////////////////

class TaxiCr0 {
   // variables
   TaxiCr0_CNT Tx_rec[16];
   // different sizes primekeys (pseudo random values generated at InitCrypt)
   unsigned int PrimeKey[ 16 * 2 + ( // some extra key bytes for shifting
      prime_16 + prime_17 + prime_18 + prime_19 + prime_20 + prime_21 + prime_22 + prime_23 +
      prime_24 + prime_25 + prime_26 + prime_27 + prime_28 + prime_29 + prime_30 + prime_31 )]; 

   ////////////////////////////////////////////////////////////////////////////
public:
   ~TaxiCr0(){memset(PrimeKey,0,sizeof(PrimeKey));memset(Tx_rec,0,sizeof(Tx_rec));}
   static int Gradation(){return 4;};
   static int KeySize(){return TaxiCr0_KeySize;}
   // setting passwords and initializing variables
   void InitCrypt(char *pw_,__int64 &rp_) {
      union ui64 {
         unsigned __int64 i;
         unsigned char u[8];
         char c[8];
      };
      unsigned char PassWord[TaxiCr0_KeySize];
      unsigned char password[TaxiCr0_KeySize];
      ui64 randpass[3] = { 0x456789abe82a5375, 0x24683579468a579b, 0xfdb90eca86427531 };
      if( rp_ ) randpass[0].i = rp_;
      TaxiCr0_NextRand(randpass[0].i);
      TaxiCr0_NextRand(randpass[1].i,randpass[0].i);
      TaxiCr0_NextRand(randpass[1].i);
      TaxiCr0_NextRand(randpass[2].i,randpass[1].i);
      TaxiCr0_NextRand(randpass[2].i);
      TaxiCr0_NextRand(randpass[0].i,randpass[2].i);
      unsigned char *key;
      for(key = (unsigned char*)PrimeKey; key < sizeof(PrimeKey)+(unsigned char*)PrimeKey; key++ )
         *key = 0x55;
      unsigned char *pw;
      if( !pw_ ) {
         unsigned char i;
         for( i=0,pw=password; i<sizeof(password); i++) {
            *pw++ = randpass[(i/8)%3].u[i&7];
            if( !(i&7) ) {
               TaxiCr0_NextRand(randpass[((i/8)+1)%3].i,randpass[(i/8)%3].i);
            }
         }
         pw_ = (char*)password;
      }
      {
         unsigned char i,j;
         for( i=sizeof(PassWord),pw=PassWord; i && *pw_; i--)
            *pw++=*pw_++;
         if( *pw_ ) {
            unsigned char c=0;
            do {
               c+=3;
               for( i=sizeof(PassWord),pw=PassWord; i && *pw_; i--)
                  *pw++ += ror(*(pw_++),c);
            } while (c<60 && *pw_);
         }
         else {
            for( j=0; i; i--,j++) {
               if( !(j&7) ) {
                  TaxiCr0_NextRand(randpass[((j/8)+1)%3].i,randpass[(j/8)%3].i);
                  pw_=randpass[((j/8)+1)%3].c;
               }
               *pw++=*pw_++;
            }
         }
      }
      unsigned int i;
      unsigned char *rp = randpass[0].u+2;
      unsigned char j = 0, l = 0;
      unsigned __int64 k=1001001001001;
      pw = PassWord;
      for(i=0; i<17; i++) {
         for(key = (unsigned char*)PrimeKey; key < sizeof(PrimeKey)+(unsigned char*)PrimeKey; key++ ) {
            l = *pw;
            *key = j = *key ^ *rp ^ l ^ j ^ 0x3c;
            k = shl(k+rol(unsigned int(l),i),3);
            l = rol(l);
            j = ror(j);
            if( ++pw >= PassWord+sizeof(PassWord) ) {
               pw = PassWord;
            }
            *pw += l;
            if( ++rp >= randpass[0].u+6 ) {
               rp = randpass[0].u+2;
               TaxiCr0_NextRand(randpass[0].i,k);
               k=1001001001001;
            }
         }
      }
      TaxiCr0_NextRand(randpass[0].i,randpass[2].i);
      TaxiCr0_NextRand(randpass[0].i,*(__int64*)(PassWord+3));
      TaxiCr0_NextRand(randpass[1].i,randpass[0].i);
      TaxiCr0_NextRand(randpass[1].i,*(__int64*)(PassWord+11));
      TaxiCr0_NextRand(randpass[2].i,randpass[1].i);
      TaxiCr0_NextRand(randpass[2].i,*(__int64*)(PassWord+23));
      TaxiCr0_NextRand(randpass[0].i,randpass[2].i);
      TaxiCr0_NextRand(randpass[0].i,*(__int64*)(PassWord+29));
      unsigned int m=-1; // mask of active keys (value generated in the first phase)
      for(j=0; j<16; j++) { // random erase 16 bits
         while( !(m&1) ) m = ror(m); // rotate while lower bit 1
         m = ror(m&-2,randpass[j/8].u[j]); // erase lower bit and random rotate
      }
      unsigned int idx = 0;
      for( i=0,j=0; j<16; j++,i++) {
         while(m&(1<<i))i++;
         Tx_rec[j].prime = TaxiCr0_prime[i]; // prime number
         Tx_rec[j].counter = 0; // default start address is zero (overwritable by overhead parameter)
         Tx_rec[j].key_index = idx;  // set primekeys locations
         idx += TaxiCr0_prime[i] + 2; // inc with key length
      }
   }
   ////////////////////////////////////////////////////////////////////////////
   // symetric procedure for crypting and recrypting
#pragma warning( push )
#pragma warning(disable:4731)
   void __stdcall CryptData(unsigned char *InBuf,unsigned char *OutBuf,unsigned int Count,unsigned __int64 overhead=-1) {
#ifdef ASMCODE
      __asm {
         mov   esi,this
         mov   edi,dword ptr [overhead+4]       // number of previously crypted dwords (high dword) 
         mov   ebx,dword ptr [overhead]         // number of previously crypted dwords (low dword)
         mov   eax,edi
         and   eax,ebx
         cmp   eax,-1
         je    endif1                           // -1 not applied (applies the current counters)
            push  ebp
            mov   ecx,15 * TYPE TaxiCr0_CNT
            beg0:;
               movzx ebp,[esi+ecx].Tx_rec.prime
               mov   eax,edi
               xor   edx,edx
               div   ebp
               mov   eax,ebx
               div   ebp
               mov   [esi+ecx].Tx_rec.counter,dl    // preset primekey counter
             sub   ecx, TYPE TaxiCr0_CNT
            jns    beg0
            pop   ebp
         endif1:;

         xor   ebx,ebx
         xor   ecx,ecx
         xor   edi,edi
         beg1:;                                 // begin of loop of byte cryptic
         sub   Count,4
         jc    end1
            xor   ebx,ebx
            xor   ecx,ecx
            xor   edi,edi
            mov   eax,15 * TYPE TaxiCr0_CNT
            beg2:;

               mov   dh,[esi+eax].Tx_rec.counter
               mov   dl,dh
               inc   dh                              // increment primekey counter
               cmp   dh,[esi+eax].Tx_rec.prime
               jne   l2_0
                  xor   dh,dh                        // reset primekey counter
               l2_0:;
               mov   [esi+eax].Tx_rec.counter,dh     // store primekey counter
               movzx edx,dl
               add   dx,[esi+eax].Tx_rec.key_index
               lea   edx,[esi+edx*4].PrimeKey
               xor   edi,dword ptr [edx]             // get primekey bytes for construct unmasked key 0
               xor   ebx,dword ptr [edx]+3           // get primekey bytes (shifted 3) for construct key 1
               xor   ecx,dword ptr [edx]+6           // get primekey bytes (shifted 6) for construct key 2

             sub   eax, TYPE TaxiCr0_CNT
            jns   beg2

            mov   edx,InBuf
            mov   eax,dword ptr [edx] // load source text byte
            add   edx,4
            mov   InBuf,edx

            xor   eax,ecx     // key 2 only temporary xor
            add   eax,ebx     // key 1 only temporary offset
            bswap eax
            xor   eax,ebx     // key 1 only temporary xor
            add   eax,ecx     // key 2 only temporary offset
            bswap eax
            xor   eax,ecx     // key 2 only temporary xor
            add   eax,ebx     // key 1 only temporary offset

            xor   eax,edi     // key 0 byte permanent xor

            sub   eax,ebx     // restore key 1 temporary offset
            xor   eax,ecx     // restore key 2 temporary xor
            bswap eax
            sub   eax,ecx     // restore key 2 temporary offset
            xor   eax,ebx     // restore key 1 temporary xor
            bswap eax
            sub   eax,ebx     // restore key 1 temporary offset
            xor   eax,ecx     // restore key 2 temporary xor

            mov   edx,OutBuf
            mov   dword ptr [edx],eax // store crypted text byte
            add   edx,4
            mov   OutBuf,edx
         
         jmp   beg1
         end1:;
         add   Count,4
         jz    end3
         mov   edx,edi
         mov   esi,InBuf
         mov   edi,OutBuf
         beg3:;
            mov   al,byte ptr [esi] // load source text byte
            inc   esi
            xor   al,bl     // xor remaind byte
            xor   al,dl     // xor remaind byte
            xor   al,cl     // xor remaind byte
            ror   ebx,8
            rol   edx,8
            rol   ecx,10
            mov   byte ptr [edi],al // store crypted text byte
            inc   edi
            sub   Count,1
         jnz   beg3
         end3:;
      }
#else
        if( overhead!= -1 ) {
            for(int c=0; c<16; c++){
                Tx_rec[c].counter = overhead % Tx_rec[c].prime;
            }
        }
        unsigned int key0=0,key1=0,key2=0,data;
        typedef union { unsigned int *i; unsigned char*c; } UNI;
        UNI in,out,key;
        in.c=InBuf;
        out.c=OutBuf;
        for(; Count>3; Count-=4){
            key0=0;
            key1=0;
            key2=0;
            for(int c=0; c<16; c++){
                key.i = &PrimeKey[ Tx_rec[c].key_index + Tx_rec[c].counter ];
                if(  ++Tx_rec[c].counter >=  Tx_rec[c].prime ) Tx_rec[c].counter = 0;
                key0 ^= *key.i; key.c+=3;
                key1 ^= *key.i; key.c+=3;
                key2 ^= *key.i;
            }
            data = *in.i++;
            
            data ^= key2;
            data += key1;
            bswap(data);
            data ^= key1;
            data += key2;
            bswap(data);
            data ^= key2;
            data += key1;
            
            data ^= key0;

            data -= key1;
            data ^= key2;
            bswap(data);
            data -= key2;
            data ^= key1;
            bswap(data);
            data -= key1;
            data ^= key2;

            *out.i++ = data;
        }
        if( Count ) {
            for(; Count; Count--){
                *out.c++ = *in.c++ ^ (unsigned char)(key1 ^ key2 ^ key0);
                key1 = ror(key1,8);
                key0 = rol(key0,8);
                key2 = rol(key2,10);
            }
        }
#endif
   }
#pragma warning( pop )
   ////////////////////////////////////////////////////////////////////////////
};
#pragma pack( pop )

///////////////////////////////////////////////////////////////////////////////
#endif // _TAXICR0_H_