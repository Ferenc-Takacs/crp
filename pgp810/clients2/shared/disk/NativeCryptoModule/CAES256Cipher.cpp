/*____________________________________________________________________________
		Copyright (C) 2002 PGP Corporation
        All rights reserved.

        $Id: CAES256Cipher.cpp,v 1.1.2.1 2003/03/10 02:14:31 wjb Exp $
____________________________________________________________________________*/

#include "pgpClassesConfig.h"
#include "pgpDiskPubTypes.h"

#include "CCRC32.h"
//#include "Cast5.h"
//#include "Cast5Box.h"

typedef unsigned char		word8;	
typedef unsigned short		word16;	
typedef unsigned int		word32;

#include "pgpDiskAES.h"
#include "pgpDiskAESBoxes.h"
#include "CAES256Cipher.h"

#include "pgpClientErrors.h"

_USING_PGP

// Class CAES256Cipher member functions

CAES256Cipher::CAES256Cipher(PGPdiskEncryptionAlgorithm algorithm)
	: CCipher(algorithm), mIsKeyAttached(FALSE), mPCurKeyInfo(NULL)
{
	pgpAssert(algorithm == kPGPdiskAES256Algorithm);

	mUseOldMethod = FALSE;

#if !PGP_EXCEPTIONS
	if (Status().IsntError())
		Status() = CCipher::Status();

	if (Status().IsntError())
		Status() = mKeyInfo1.Status();

	if (Status().IsntError())
		Status() = mKeyInfo2.Status();
#endif	// !PGP_EXCEPTIONS
}

SMART_ERROR 
CAES256Cipher::Validate() const
{
	SMART_ERROR_DECLARE
/*
		if (!IsKeyAttached())
#if PGP_EXCEPTIONS
		THROW_PGPERROR(kPGPError_BadParams);
#else	// !PGP_EXCEPTIONS
		error.pgpErr = kPGPError_BadParams;

	if (error.IsntError())
#endif	// PGP_EXCEPTIONS
	{
		CCRC32	crc;

		crc.Continue(S1, sizeof(S1) / sizeof(PGPUInt32));
		crc.Continue(S2, sizeof(S2) / sizeof(PGPUInt32));
		crc.Continue(S3, sizeof(S3) / sizeof(PGPUInt32));
		crc.Continue(S4, sizeof(S4) / sizeof(PGPUInt32));
		crc.Continue(S5, sizeof(S5) / sizeof(PGPUInt32));
		crc.Continue(S6, sizeof(S6) / sizeof(PGPUInt32));
		crc.Continue(S7, sizeof(S7) / sizeof(PGPUInt32));
		crc.Continue(S8, sizeof(S8) / sizeof(PGPUInt32));

		if (crc.GetCRC() != ValidationCRC)
	#if PGP_EXCEPTIONS
			THROW_PGPERROR(kPGPError_CorruptData);
	#else	// !PGP_EXCEPTIONS
			error.pgpErr = kPGPError_CorruptData;
	#endif	// PGP_EXCEPTIONS
	}
*/
	SMART_ERROR_RETURN
}

void 
CAES256Cipher::AttachKey(
	const Crypto::SymmetricKey&		key, 
	const Crypto::PassphraseSalt&	salt)
{
	mKeyInfo1.Wipe();
	mKeyInfo2.Wipe();

	mKeyInfo1->key	= key;
	mKeyInfo1->salt	= salt;

	// Setup key 2.
	*mKeyInfo2 = *mKeyInfo1;
	mKeyInfo2.FlipBytes();

	mTrueIfUsingKey1 = TRUE;
	mPCurKeyInfo = mKeyInfo1.Get();

	mIsKeyAttached = TRUE;
}

void 
CAES256Cipher::FlipKeyBytes()
{
	pgpAssert(IsKeyAttached());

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
CAES256Cipher::Encrypt(const void *in, void *out, PGPUInt32 numBlocks) const
{
	pgpAssert(IsKeyAttached());
	pgpAssertAddrValid(in, VoidAlign);
	pgpAssertAddrValid(out, VoidAlign);

	PGPByte	*dataIn		= static_cast<PGPByte *>(const_cast<void *>(in));
	PGPByte	*dataOut	= static_cast<PGPByte *>(out);

	memset( mPCurKeyInfo->aes,0x00,kMaxAESContextSize);
	aes256Key( mPCurKeyInfo->aes, mPCurKeyInfo->key.bytes );

	for (PGPUInt32 i = 0; i < numBlocks; i++)
	{
		aesEncrypt( mPCurKeyInfo->aes,
			dataIn + (i*NumEncryptBytes()), 
			dataOut + (i*NumEncryptBytes()));
	}

	memset( mPCurKeyInfo->aes,0x00,kMaxAESContextSize);
}

void 
CAES256Cipher::Decrypt(const void *in, void *out, PGPUInt32 numBlocks) const
{
	pgpAssert(IsKeyAttached());
	pgpAssertAddrValid(in, VoidAlign);
	pgpAssertAddrValid(out, VoidAlign);

	PGPByte	*dataIn		= static_cast<PGPUInt8 *>(const_cast<void *>(in));
	PGPByte	*dataOut	= static_cast<PGPUInt8 *>(out);

	memset( mPCurKeyInfo->aes,0x00,kMaxAESContextSize);
	aes256Key( mPCurKeyInfo->aes, mPCurKeyInfo->key.bytes );

	for (PGPUInt32 i = 0; i < numBlocks; i++)
	{
		aesDecrypt( mPCurKeyInfo->aes,
			dataIn + (i*NumEncryptBytes()), 
			dataOut + (i*NumEncryptBytes()));
	}

	memset( mPCurKeyInfo->aes,0x00,kMaxAESContextSize);
}

SMART_ERROR
CAES256Cipher::EncryptCFB(PGPUInt64 startBlockIndex, PGPUInt32 numBlocks,
                        const void *inBlocks, void *outBlocks) const // taxi
{
	SMART_ERROR_DECLARE
#if PGP_EXCEPTIONS
		THROW_PGPERROR(kPGPError_BadParams);
#else	// !PGP_EXCEPTIONS
		error.pgpErr = kPGPError_BadParams;
#endif	// PGP_EXCEPTIONS
	SMART_ERROR_RETURN
}

SMART_ERROR
CAES256Cipher::DecryptCFB(PGPUInt64 startBlockIndex, PGPUInt32 numBlocks,
                        const void *inBlocks, void *outBlocks) const // taxi
{
	SMART_ERROR_DECLARE
#if PGP_EXCEPTIONS
		THROW_PGPERROR(kPGPError_BadParams);
#else	// !PGP_EXCEPTIONS
		error.pgpErr = kPGPError_BadParams;
#endif	// PGP_EXCEPTIONS
	SMART_ERROR_RETURN
}

void 
CAES256Cipher::EncryptCFBdbl(
	PGPUInt32			ivs[], 
	const PGPUInt32*	src, 
	PGPUInt32*			dest, 
	PGPUInt32			len) const
{
	pgpAssert(IsKeyAttached());
	pgpAssertAddrValid(src, PGPUIn32);
	pgpAssertAddrValid(dest, PGPUIn32);

	memset( mPCurKeyInfo->aes,0x00,kMaxAESContextSize);
	aes256Key( mPCurKeyInfo->aes, mPCurKeyInfo->key.bytes );

	aesEncryptCFBdbl( mPCurKeyInfo->aes, ivs, src, dest, len );

	memset( mPCurKeyInfo->aes,0x00,kMaxAESContextSize);
}

void 
CAES256Cipher::DecryptCFBdbl(
	PGPUInt32			ivs[], 
	const PGPUInt32*	src, 
	PGPUInt32*			dest, 
	PGPUInt32			len) const
{
	pgpAssert(IsKeyAttached());
	pgpAssertAddrValid(src, PGPUIn32);
	pgpAssertAddrValid(dest, PGPUIn32);

	memset( mPCurKeyInfo->aes,0x00,kMaxAESContextSize);
	aes256Key( mPCurKeyInfo->aes, mPCurKeyInfo->key.bytes );

	aesDecryptCFBdbl( mPCurKeyInfo->aes, ivs, src, dest, len );

	memset( mPCurKeyInfo->aes,0x00,kMaxAESContextSize);
}

SMART_ERROR 
CAES256Cipher::ExportCipher(void *buffer, PGPUInt32 sizeBuffer) const
{
	pgpAssert(IsKeyAttached());
	pgpAssertAddrValid(buffer, VoidAlign);

	SMART_ERROR_DECLARE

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
CAES256Cipher::ImportCipher(const void *buffer, PGPUInt32 sizeBuffer)
{
	pgpAssert(!IsKeyAttached());
	pgpAssertAddrValid(buffer, VoidAlign);

	SMART_ERROR_DECLARE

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
