# Microsoft Developer Studio Project File - Name="PGPdiskEngine" - Package Owner=<4>
# Microsoft Developer Studio Generated Build File, Format Version 6.00
# ** DO NOT EDIT **

# TARGTYPE "Win32 (x86) Dynamic-Link Library" 0x0102

CFG=PGPDISKENGINE - WIN32 DEBUG
!MESSAGE This is not a valid makefile. To build this project using NMAKE,
!MESSAGE use the Export Makefile command and run
!MESSAGE 
!MESSAGE NMAKE /f "PGPdiskEngine.mak".
!MESSAGE 
!MESSAGE You can specify a configuration when running NMAKE
!MESSAGE by defining the macro CFG on the command line. For example:
!MESSAGE 
!MESSAGE NMAKE /f "PGPdiskEngine.mak" CFG="PGPDISKENGINE - WIN32 DEBUG"
!MESSAGE 
!MESSAGE Possible choices for configuration are:
!MESSAGE 
!MESSAGE "PGPdiskEngine - Win32 Release" (based on "Win32 (x86) Dynamic-Link Library")
!MESSAGE "PGPdiskEngine - Win32 Debug" (based on "Win32 (x86) Dynamic-Link Library")
!MESSAGE 

# Begin Project
# PROP AllowPerConfigDependencies 0
# PROP Scc_ProjName ""
# PROP Scc_LocalPath "Desktop"
CPP=cl.exe
MTL=midl.exe
RSC=rc.exe

!IF  "$(CFG)" == "PGPdiskEngine - Win32 Release"

# PROP BASE Use_MFC 0
# PROP BASE Use_Debug_Libraries 0
# PROP BASE Output_Dir "Release"
# PROP BASE Intermediate_Dir "Release"
# PROP BASE Target_Dir ""
# PROP Use_MFC 0
# PROP Use_Debug_Libraries 0
# PROP Output_Dir "Release"
# PROP Intermediate_Dir "Release"
# PROP Ignore_Export_Lib 0
# PROP Target_Dir ""
# ADD BASE CPP /nologo /MT /W3 /GX /O2 /D "WIN32" /D "NDEBUG" /D "_WINDOWS" /YX /FD /c
# ADD CPP /nologo /MT /W3 /WX /GX /O2 /Oy- /I "..\..\..\libs2\pfl\common" /I "..\..\..\libs2\pfl\common\classes" /I "..\..\..\libs2\pfl\win32" /I "..\..\..\libs2\pfl\win32\classes" /I "..\..\..\libs2\pgpsdk\pub\include" /I "..\..\..\libs2\pgpsdk\win32\pub\include" /I "..\..\shared" /I "..\..\shared\disk" /I "..\..\shared\disk\NativeCryptoModule" /I "..\..\shared\win32" /I "..\..\shared\disk\PGPWraps" /I "..\..\clientlib\pub" /I "..\shared" /D "NDEBUG" /D PGP_DEBUG=0 /D "WIN32" /D "_WINDOWS" /D "PGP_WIN32" /D "PGPDISK_ENGINE" /D OVERRIDE_BUILDFLAGS=1 /YX"pgpClassesConfig.h" /FD /c
# ADD BASE MTL /nologo /D "NDEBUG" /mktyplib203 /o "NUL" /win32
# ADD MTL /nologo /D "NDEBUG" /mktyplib203 /o "NUL" /win32
# ADD BASE RSC /l 0x409 /d "NDEBUG"
# ADD RSC /l 0x409 /d "NDEBUG" /d OVERRIDE_BUILDFLAGS=1
BSC32=bscmake.exe
# ADD BASE BSC32 /nologo
# ADD BSC32 /nologo
LINK32=link.exe
# ADD BASE LINK32 kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib odbccp32.lib /nologo /subsystem:windows /dll /machine:I386
# ADD LINK32 kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib odbccp32.lib /nologo /subsystem:windows /dll /machine:I386 /out:"..\..\..\Build\Win32\Release\PGPdiskEngine.dll" /ignore:4089
# SUBTRACT LINK32 /pdb:none

!ELSEIF  "$(CFG)" == "PGPdiskEngine - Win32 Debug"

# PROP BASE Use_MFC 0
# PROP BASE Use_Debug_Libraries 1
# PROP BASE Output_Dir "Debug"
# PROP BASE Intermediate_Dir "Debug"
# PROP BASE Target_Dir ""
# PROP Use_MFC 0
# PROP Use_Debug_Libraries 1
# PROP Output_Dir "Debug"
# PROP Intermediate_Dir "Debug"
# PROP Ignore_Export_Lib 0
# PROP Target_Dir ""
# ADD BASE CPP /nologo /MTd /W3 /Gm /GX /Zi /Od /D "WIN32" /D "_DEBUG" /D "_WINDOWS" /YX /FD /c
# ADD CPP /nologo /MTd /W3 /WX /Gi /GX /ZI /Od /I "..\..\..\libs2\pfl\common" /I "..\..\..\libs2\pfl\common\classes" /I "..\..\..\libs2\pfl\win32" /I "..\..\..\libs2\pfl\win32\classes" /I "..\..\..\libs2\pgpsdk\pub\include" /I "..\..\..\libs2\pgpsdk\win32\pub\include" /I "..\..\shared" /I "..\..\shared\disk" /I "..\..\shared\disk\NativeCryptoModule" /I "..\..\shared\win32" /I "..\..\shared\disk\PGPWraps" /I "..\..\clientlib\pub" /I "..\shared" /D "_DEBUG" /D "DEBUG" /D PGP_DEBUG=1 /D "WIN32" /D "_WINDOWS" /D "PGP_WIN32" /D "PGPDISK_ENGINE" /D OVERRIDE_BUILDFLAGS=1 /FR /YX"pgpClassesConfig.h" /FD /Gs /I /I /Gs /c
# ADD BASE MTL /nologo /D "_DEBUG" /mktyplib203 /o "NUL" /win32
# ADD MTL /nologo /D "_DEBUG" /mktyplib203 /o "NUL" /win32
# ADD BASE RSC /l 0x409 /d "_DEBUG"
# ADD RSC /l 0x409 /d "_DEBUG" /d OVERRIDE_BUILDFLAGS=1
BSC32=bscmake.exe
# ADD BASE BSC32 /nologo
# ADD BSC32 /nologo
LINK32=link.exe
# ADD BASE LINK32 kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib odbccp32.lib /nologo /subsystem:windows /dll /debug /machine:I386 /pdbtype:sept
# ADD LINK32 kernel32.lib user32.lib gdi32.lib winspool.lib comdlg32.lib advapi32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib odbc32.lib odbccp32.lib /nologo /subsystem:windows /dll /debug /machine:I386 /out:"..\..\..\Build\Win32\Debug\PGPdiskEngine.dll" /pdbtype:sept

!ENDIF 

# Begin Target

# Name "PGPdiskEngine - Win32 Release"
# Name "PGPdiskEngine - Win32 Debug"
# Begin Group "PGPdiskEngineWin32 Source"

# PROP Default_Filter ""
# Begin Source File

SOURCE=.\Source\CDriverCommImpWin32.cpp
# End Source File
# Begin Source File

SOURCE=.\Source\CDriverCommImpWin32.h
# End Source File
# Begin Source File

SOURCE=.\Source\CEngineImpFactoryWin32.cpp
# End Source File
# Begin Source File

SOURCE=.\Source\CEngineImpFactoryWin32.h
# End Source File
# Begin Source File

SOURCE=.\Source\CEngineSubsystemsWin32.cpp
# End Source File
# Begin Source File

SOURCE=.\Source\CEngineSubsystemsWin32.h
# End Source File
# Begin Source File

SOURCE=.\Source\CPGPdiskDiskImpWin32.cpp
# End Source File
# Begin Source File

SOURCE=.\Source\CPGPdiskDiskImpWin32.h
# End Source File
# Begin Source File

SOURCE=.\Source\DllMain.cpp
# End Source File
# Begin Source File

SOURCE=.\Source\Resource.h
# End Source File
# End Group
# Begin Group "PGPdiskEngine Source"

# PROP Default_Filter ""
# Begin Source File

SOURCE=..\shared\AnsiCTest.c

!IF  "$(CFG)" == "PGPdiskEngine - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskEngine - Win32 Debug"

# ADD CPP /Za

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\shared\CDriverComm.cpp
# End Source File
# Begin Source File

SOURCE=..\shared\CDriverComm.h
# End Source File
# Begin Source File

SOURCE=..\shared\CDriverCommImp.cpp
# End Source File
# Begin Source File

SOURCE=..\shared\CDriverCommImp.h
# End Source File
# Begin Source File

SOURCE=..\shared\CEngineImpFactory.cpp
# End Source File
# Begin Source File

SOURCE=..\shared\CEngineImpFactory.h
# End Source File
# Begin Source File

SOURCE=..\shared\CEngineSubsystems.cpp
# End Source File
# Begin Source File

SOURCE=..\shared\CEngineSubsystems.h
# End Source File
# Begin Source File

SOURCE=..\shared\CIter.h
# End Source File
# Begin Source File

SOURCE=..\shared\CPGPdiskContext.cpp
# End Source File
# Begin Source File

SOURCE=..\shared\CPGPdiskContext.h
# End Source File
# Begin Source File

SOURCE=..\shared\CPGPdiskDisk.cpp
# End Source File
# Begin Source File

SOURCE=..\shared\CPGPdiskDisk.h
# End Source File
# Begin Source File

SOURCE=..\shared\CPGPdiskDiskImp.cpp
# End Source File
# Begin Source File

SOURCE=..\shared\CPGPdiskDiskImp.h
# End Source File
# Begin Source File

SOURCE=..\shared\CPGPdiskDiskSet.cpp
# End Source File
# Begin Source File

SOURCE=..\shared\CPGPdiskDiskSet.h
# End Source File
# Begin Source File

SOURCE=..\shared\CPGPdiskHeaders.cpp
# End Source File
# Begin Source File

SOURCE=..\shared\CPGPdiskHeaders.h
# End Source File
# Begin Source File

SOURCE=..\shared\CPGPdiskUser.cpp
# End Source File
# Begin Source File

SOURCE=..\shared\CPGPdiskUser.h
# End Source File
# Begin Source File

SOURCE=..\shared\CPGPdiskUserSet.cpp
# End Source File
# Begin Source File

SOURCE=..\shared\CPGPdiskUserSet.h
# End Source File
# Begin Source File

SOURCE=..\shared\PGPdiskEngineExports.cpp
# End Source File
# Begin Source File

SOURCE=..\shared\PGPdiskOldCrypto.h
# End Source File
# Begin Source File

SOURCE=..\shared\PGPdiskOldFormat.h
# End Source File
# End Group
# Begin Group "PGPdisk Source"

# PROP Default_Filter ""
# Begin Group "NativeCryptoModule"

# PROP Default_Filter ""
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\CAES256Cipher.cpp
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\CAES256Cipher.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\Cast5.cpp
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\Cast5.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\Cast5Box.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\CCast5Cipher.cpp
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\CCast5Cipher.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\CCipher.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\CTaxiCipher.cpp
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\CTaxiCipher.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\CTwofishCipher.cpp
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\CTwofishCipher.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\pgpDiskAES.c
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\pgpDiskAES.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\pgpDiskAESBoxes.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\Twofish.c
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\Twofish86.asm

!IF  "$(CFG)" == "PGPdiskEngine - Win32 Release"

# Begin Custom Build
OutDir=.\Release
ProjDir=.
InputPath=..\..\shared\disk\NativeCryptoModule\Twofish86.asm

"$(Outdir)\Twofish86.obj" : $(SOURCE) "$(INTDIR)" "$(OUTDIR)"
	"$(NT4DDKROOT)\bin\ml.exe" -coff -Cx -WX -Zm -c -DMASM6 /Fo"$(Outdir)\Twofish86.obj" "$(ProjDir)\..\..\shared\disk\NativeCryptoModule\Twofish86.asm"

# End Custom Build

!ELSEIF  "$(CFG)" == "PGPdiskEngine - Win32 Debug"

# Begin Custom Build
OutDir=.\Debug
ProjDir=.
InputPath=..\..\shared\disk\NativeCryptoModule\Twofish86.asm

"$(Outdir)\Twofish86.obj" : $(SOURCE) "$(INTDIR)" "$(OUTDIR)"
	"$(NT4DDKROOT)\bin\ml.exe" -coff -Cx -WX -Zd -Zi -Zm -c -DMASM6 -DDEBUG /Fo"$(Outdir)\Twofish86.obj" "$(ProjDir)\..\..\shared\disk\NativeCryptoModule\Twofish86.asm"

# End Custom Build

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\TwofishAES.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\TwofishCPUType.asm

!IF  "$(CFG)" == "PGPdiskEngine - Win32 Release"

# Begin Custom Build
OutDir=.\Release
ProjDir=.
InputPath=..\..\shared\disk\NativeCryptoModule\TwofishCPUType.asm

"$(Outdir)\TwofishCPUType.obj" : $(SOURCE) "$(INTDIR)" "$(OUTDIR)"
	"$(NT4DDKROOT)\bin\ml.exe" -coff -Cx -WX -Zm -c -DMASM6 /Fo"$(Outdir)\TwofishCPUType.obj" "$(ProjDir)\..\..\shared\disk\NativeCryptoModule\TwofishCPUType.asm"

# End Custom Build

!ELSEIF  "$(CFG)" == "PGPdiskEngine - Win32 Debug"

# Begin Custom Build
OutDir=.\Debug
ProjDir=.
InputPath=..\..\shared\disk\NativeCryptoModule\TwofishCPUType.asm

"$(Outdir)\TwofishCPUType.obj" : $(SOURCE) "$(INTDIR)" "$(OUTDIR)"
	"$(NT4DDKROOT)\bin\ml.exe" -coff -Cx -WX -Zd -Zi -Zm -c -DMASM6 -DDEBUG /Fo"$(Outdir)\TwofishCPUType.obj" "$(ProjDir)\..\..\shared\disk\NativeCryptoModule\TwofishCPUType.asm"

# End Custom Build

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\TwofishPlatform.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\TwofishTable.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\UNativeCryptoModule.cpp
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\UNativeCryptoModule.h
# End Source File
# End Group
# Begin Group "PGPWraps"

# PROP Default_Filter ""
# Begin Source File

SOURCE=..\..\shared\disk\PGPWraps\CPGPclPrefs.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\PGPWraps\CPGPContext.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\PGPWraps\CPGPData.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\PGPWraps\CPGPGlobalRandomPool.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\PGPWraps\CPGPKey.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\PGPWraps\CPGPKeyDB.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\PGPWraps\CPGPtlsContext.h
# End Source File
# End Group
# Begin Source File

SOURCE=..\..\shared\disk\CCipherContext.cpp
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\CCipherContext.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\CCRC32.cpp
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\CCRC32.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\Crypto.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\CSHA.cpp
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\CSHA.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\DriverAPI.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\FileSys.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\pgpClientErrors.c
# End Source File
# Begin Source File

SOURCE=..\..\shared\pgpClientErrors.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\pgpDiskBase.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\pgpDiskEngine.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\pgpDiskPubTypes.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\UCommonStrings.cpp
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\UCommonStrings.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\UConstantNames.cpp
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\UConstantNames.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\UCryptoFactory.cpp
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\UCryptoFactory.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\UFileSys.cpp
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\UFileSys.h
# End Source File
# End Group
# Begin Group "PFL"

# PROP Default_Filter ""
# Begin Group "classes"

# PROP Default_Filter ""
# Begin Group "win32"

# PROP Default_Filter ""
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\CComLibrary.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\CComObject.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\CDC.cpp
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\CFileImpWin32.cpp
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\CFileImpWin32.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\CMessageBox.cpp
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\CMutexImpWin32.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\CPath.cpp
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\CPath.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\CPFLImpFactoryWin32.cpp
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\CPFLImpFactoryWin32.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\CRegistryKey.cpp
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\CRegistryKey.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\CSemaphoreImpWin32.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\CSpinLockImpWin32.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\CThreadImpWin32.cpp
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\CThreadImpWin32.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\CTimerImpWin32.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\CWindow.cpp
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\CWindow.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\NewAndDeleteWin32.cpp
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\UDebugWin32.cpp
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\UDynLink.cpp
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\UDynLink.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\UModuleInstance.cpp
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\UModuleInstance.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\UTimeWin32.cpp
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\UUnicode.cpp
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\UUnicode.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\UWinVersion.cpp
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\UWinVersion.h
# End Source File
# End Group
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CArray.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CComboError.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CErrorState.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CFile.cpp
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CFile.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CFileImp.cpp
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CFileImp.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CHashTable.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CImp.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CImpFactory.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CList.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CLookasideList.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CMutex.cpp
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CMutex.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CMutexImp.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CPFLImpFactory.cpp
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CPFLImpFactory.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CQueue.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CRMWOLock.cpp
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CRMWOLock.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CSecureObject.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CSecureString.cpp
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CSecureString.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CSemaphore.cpp
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CSemaphore.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CSemaphoreImp.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CSpinLock.cpp
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CSpinLock.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CSpinLockImp.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CStack.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CString.cpp
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CString.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CSubsystem.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CSubsystems.cpp
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CSubsystems.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CThread.cpp
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CThread.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CThreadImp.cpp
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CThreadImp.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CTimer.cpp
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CTimer.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CTimerImp.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\NewAndDelete.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\PFLConstants.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\SingletonMacros.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\UDebug.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\UMath.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\UStaticCpp.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\UString.cpp
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\UString.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\UTime.h
# End Source File
# End Group
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pflPrefs.c
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pflPrefs.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pflPrefTypes.c
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pflPrefTypes.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpDebug.c
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpDebug.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpEndianConversion.c
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpEndianConversion.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpFileIO.c
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpFileIO.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpFileSpec.c
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpFileSpec.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpFileSpecStd.c
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpFileSpecStd.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpFileSpecVTBL.c
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpFileSpecVTBL.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\pgpFileSpecWin32.c
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpFileUtilities.c
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpFileUtilities.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpHex.c
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpHex.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpIO.c
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpIO.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpLeaks.c
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpLeaks.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpMem.c
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpMem.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpMemoryIO.c
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpMemoryIO.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpMemoryMgr.c
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpMemoryMgrPriv.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\pgpMemoryMgrWin32.c
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpMutex.c
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpPFLErrors.c
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpPFLErrors.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpRMWOLock.c
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpSemaphore.c
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpStdFileIO.c
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpStdFileIO.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpStrings.c
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpStrings.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpTypes.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpUnicode.c
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\pgpUnicodeWin32.c
# End Source File
# End Group
# Begin Group "Resources"

# PROP Default_Filter ""
# End Group
# Begin Source File

SOURCE=.\PGPdiskEngine.rc
# End Source File
# End Target
# End Project
