/*____________________________________________________________________________
		Copyright (C) 2002 PGP Corporation
        All rights reserved.

        $Id: CAES256Cipher.h,v 1.1.2.1 2003/03/10 02:14:31 wjb Exp $
____________________________________________________________________________*/

#ifndef Included_CTaxiCipher_h	// [
#define Included_CTaxiCipher_h

#include "CCipher.h"
#include "CSecureObject.h"

#include "pgpDiskAES.h"

#include "TaxiCr0.h"

_PGP_BEGIN

// Class CTaxiCipher

class CTaxiCipher : public CCipher
{
public:
	enum 
	{
		kNumSaltBytes		= 8, 
		kNumIvsNeeded		= 0
	};

private:
	
	struct KeyInfo
	{
		Crypto::SymmetricKey	key;
		Crypto::PassphraseSalt	salt;
		TaxiCr0		crypt;
	};

	struct ExportedCipher
	{
		Crypto::SymmetricKey	key;
		Crypto::PassphraseSalt	salt;
	};

public:
	CTaxiCipher(PGPdiskEncryptionAlgorithm algorithm);
	~CTaxiCipher();

	PGPBoolean	IsKeyAttached() const {return mIsKeyAttached;}

	const Crypto::SymmetricKey&		Key() const {return mPCurKeyInfo->key;}
	const Crypto::PassphraseSalt&	Salt() const {return mPCurKeyInfo->salt;}

	PGPUInt32	SizeExportedCipher() const {return sizeof(ExportedCipher);}
	PGPUInt16	NumKeyBits() const {return TaxiCr0::KeySize()*8;}
   PGPUInt16	NumKeyBytes() const {return TaxiCr0::KeySize();}
   PGPUInt16	NumEncryptBytes() const {return TaxiCr0::Gradation();}
	PGPUInt16	NumDecryptBytes() const {return TaxiCr0::Gradation();}
	PGPUInt16	NumSaltBytes() const {return kNumSaltBytes;}
	PGPUInt16	NumIvsNeeded() const {return kNumIvsNeeded;}

	SMART_ERROR	Validate() const;

	void	AttachKey(const Crypto::SymmetricKey& key, 
		const Crypto::PassphraseSalt& salt);
	void	FlipKeyBytes();

	void	Encrypt(const void *in, void *out, PGPUInt32 numBlocks = 1) const;
	void	Decrypt(const void *in, void *out, PGPUInt32 numBlocks = 1) const;

	SMART_ERROR	EncryptCFB(PGPUInt64 startBlockIndex, PGPUInt32 numBlocks, 
		const void *inBlocks, void *outBlocks) const; //taxi
	SMART_ERROR	DecryptCFB(PGPUInt64 startBlockIndex, PGPUInt32 numBlocks, 
		const void *inBlocks, void *outBlocks) const; //taxi

	void	EncryptCFBdbl(PGPUInt32 ivs[], const PGPUInt32 *src, 
		PGPUInt32 *dest, PGPUInt32 len) const;
	void	DecryptCFBdbl(PGPUInt32 ivs[], const PGPUInt32 *src, 
		PGPUInt32 *dest, PGPUInt32 len) const;

	SMART_ERROR	ExportCipher(void *buffer, PGPUInt32 sizeBuffer) const;
	SMART_ERROR	ImportCipher(const void *buffer, PGPUInt32 sizeBuffer);

private:
	PGPBoolean	mIsKeyAttached;
	PGPBoolean	mTrueIfUsingKey1;

	KeyInfo	*mPCurKeyInfo;

	CSecureObject<KeyInfo>	mKeyInfo1;
	CSecureObject<KeyInfo>	mKeyInfo2;
};

_PGP_END

#endif	// ] Included_CTaxiCipher_h
