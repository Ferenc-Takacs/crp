


```
CRP - encrypt or decrypt files
Copyright - 2008 Ferenc Takacs
Symmetric crypting with 32 bits granulate,
pseudo random key with pseudo random length,
key length minimum cc. 10^33, maximum cc. 10^37 bytes.
Key generated from max 64 character password, and a 32 bits random seed code.
Seed code may be public, purpose the various crypted file with same password.
    Syntax:
CRP [switch]... inputfilename [switch]... [outputfilename] [switch]...
    Switch:
    /P                No password
    /Ppassword        Set password (Get password from dialog, if /P omited)
    "/Ppass word"     if password contain space
    "/Ppass"" word"   if password contain space and a " mark
    /Nhexaseedcode  at decrypt this number can be found in input filename
                      and encrypt take a random number if switch omited.
                      In this case this number writed to output file name.
    /R                not renames output file at encrypt (only with /N switch
                      and decrypt must with same /N switch)

Samples:
   CRP myfile /N12345678 /Pmypass /R
             (either encrypt or decryt to origin name 'myfile')
   CRP myfile.ext /Nfedcba98 /Pmypass
             (encrypt myfile.ext to myfile.ext_FEDCBA98.crp)
   CRP myfile.ext_FEDCBA98.crp /Pmypass
             (decrypt myfile.ext_FEDCBA98.crp to myfile.ext).
Get password with dialog if /P switch omitted.
```

