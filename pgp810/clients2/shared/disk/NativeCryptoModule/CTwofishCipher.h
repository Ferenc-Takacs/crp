/*____________________________________________________________________________
		Copyright (C) 2002 PGP Corporation
        All rights reserved.

        $Id: CTwofishCipher.h,v 1.4 2002/08/06 20:10:19 dallen Exp $
____________________________________________________________________________*/

#ifndef Included_CTwofishCipher_h	// [
#define Included_CTwofishCipher_h

#include "CCipher.h"
#include "CSecureObject.h"

extern "C"
{
	#undef CONST
	#include "TwofishAES.h"
}

_PGP_BEGIN

// Class CTwofishCipher

class CTwofishCipher : public CCipher
{
public:
	enum 
	{
		kNumKeyBits			= 256, 
		kNumKeyBytes		= kNumKeyBits / 8, 
		kNumEncryptBytes	= 16, 
		kNumDecryptBytes	= 16, 
		kNumSaltBytes		= 16, 
		kNumIvsNeeded		= 8
	};

private:
	enum
	{
		ValidationCRC	= 0x193AFD79
	};

	struct KeyInfo
	{
		Crypto::SymmetricKey	key;
		Crypto::PassphraseSalt	salt;

		keyInstance	keyInstance;
	};

	struct ExportedCipher
	{
		Crypto::SymmetricKey	key;
		Crypto::PassphraseSalt	salt;
	};

public:
	CTwofishCipher(PGPdiskEncryptionAlgorithm algorithm);
	~CTwofishCipher() { }

	PGPBoolean	IsKeyAttached() const {return mIsKeyAttached;}

	const Crypto::SymmetricKey&		Key() const {return mPCurKeyInfo->key;}
	const Crypto::PassphraseSalt&	Salt() const {return mPCurKeyInfo->salt;}

	PGPUInt32	SizeExportedCipher() const {return sizeof(ExportedCipher);}
	PGPUInt16	NumKeyBits() const {return kNumKeyBits;}
	PGPUInt16	NumKeyBytes() const {return kNumKeyBytes;}
	PGPUInt16	NumEncryptBytes() const {return kNumEncryptBytes;}
	PGPUInt16	NumDecryptBytes() const {return kNumDecryptBytes;}
	PGPUInt16	NumSaltBytes() const {return kNumSaltBytes;}
	PGPUInt16	NumIvsNeeded() const {return kNumIvsNeeded;}

	SMART_ERROR	Validate() const;

	void	AttachKey(const Crypto::SymmetricKey& key, 
		const Crypto::PassphraseSalt& salt);
	void	FlipKeyBytes();

	void	Encrypt(const void *in, void *out, PGPUInt32 numBlocks = 1) const;
	void	Decrypt(const void *in, void *out, PGPUInt32 numBlocks = 1) const;

	void	EncryptCFBdbl(PGPUInt32 ivs[], const PGPUInt32 *src, 
		PGPUInt32 *dest, PGPUInt32 len) const;
	void	DecryptCFBdbl(PGPUInt32 ivs[], const PGPUInt32 *src, 
		PGPUInt32 *dest, PGPUInt32 len) const;

	SMART_ERROR	ExportCipher(void *buffer, PGPUInt32 sizeBuffer) const;
	SMART_ERROR	ImportCipher(const void *buffer, PGPUInt32 sizeBuffer);

   SMART_ERROR	EncryptCFB(PGPUInt64 startBlockIndex, PGPUInt32 numBlocks, 
		const void *inBlocks, void *outBlocks) const; //taxi
	SMART_ERROR	DecryptCFB(PGPUInt64 startBlockIndex, PGPUInt32 numBlocks, 
		const void *inBlocks, void *outBlocks) const; //taxi

private:
	PGPBoolean	mIsKeyAttached;
	PGPBoolean	mTrueIfUsingKey1;

	KeyInfo	*mPCurKeyInfo;

	CSecureObject<KeyInfo>	mKeyInfo1;
	CSecureObject<KeyInfo>	mKeyInfo2;
};

_PGP_END

#endif	// ] Included_CTwofishCipher_h
