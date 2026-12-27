# Microsoft Developer Studio Project File - Name="PGPdiskDriverNT" - Package Owner=<4>
# Microsoft Developer Studio Generated Build File, Format Version 6.00
# ** DO NOT EDIT **

# TARGTYPE "Win32 (x86) Dynamic-Link Library" 0x0102

CFG=PGPdiskDriverNT - Win32 DebugWin2k
!MESSAGE This is not a valid makefile. To build this project using NMAKE,
!MESSAGE use the Export Makefile command and run
!MESSAGE 
!MESSAGE NMAKE /f "PGPdiskDriverNT.mak".
!MESSAGE 
!MESSAGE You can specify a configuration when running NMAKE
!MESSAGE by defining the macro CFG on the command line. For example:
!MESSAGE 
!MESSAGE NMAKE /f "PGPdiskDriverNT.mak" CFG="PGPdiskDriverNT - Win32 DebugWin2k"
!MESSAGE 
!MESSAGE Possible choices for configuration are:
!MESSAGE 
!MESSAGE "PGPdiskDriverNT - Win32 Release" (based on "Win32 (x86) Dynamic-Link Library")
!MESSAGE "PGPdiskDriverNT - Win32 Debug" (based on "Win32 (x86) Dynamic-Link Library")
!MESSAGE "PGPdiskDriverNT - Win32 DebugWin2k" (based on "Win32 (x86) Dynamic-Link Library")
!MESSAGE "PGPdiskDriverNT - Win32 ReleaseWin2k" (based on "Win32 (x86) Dynamic-Link Library")
!MESSAGE 

# Begin Project
# PROP AllowPerConfigDependencies 0
# PROP Scc_ProjName ""
# PROP Scc_LocalPath "Desktop"
CPP=cl.exe
MTL=midl.exe
RSC=rc.exe

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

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
# ADD BASE CPP /nologo /Gz /W3 /WX /Oy /Gy /D "WIN32" /D "_WINDOWS" /Oxs /c
# ADD CPP /nologo /Gz /W3 /WX /O2 /Oy- /I "$(NT4DDKROOT)\inc" /I "$(NT4DDKROOT)\inc\ddk" /I "..\..\..\libs2\pfl\common" /I "..\..\..\libs2\pfl\common\classes" /I "..\..\..\libs2\pfl\win32" /I "..\..\..\libs2\pfl\win32\classes\drvNT" /I "..\..\..\libs2\pgpsdk\pub\include" /I "..\..\..\libs2\pgpsdk\win32\pub\include" /I "..\..\shared" /I "..\..\shared\disk" /I "..\..\shared\disk\NativeCryptoModule" /I "..\..\shared\win32" /I "..\..\include" /I "..\shared" /D _WIN32_WINNT=0x0400 /D FPO=1 /D "_IDWBUILD" /D $(CPU)=1 /D PGP_DEBUG=0 /D WIN32=100 /D "STD_CALL" /D "_WINDOWS" /D CONDITION_HANDLING=1 /D NT_UP=1 /D NT_INST=0 /D _NT1X_=100 /D WINNT=1 /D WIN32_LEAN_AND_MEAN=1 /D DEVL=1 /D "NDEBUG" /D _DLL=1 /D _X86_=1 /D _MSC_VER=6000 /D "PGP_WIN32" /D "PGP_DRIVERNT" /D _CRTIMP="" /D OVERRIDE_BUILDFLAGS=1 /YX"pgpClassesConfig.h" /Oxs /Zel -cbstring /QIfdiv- /QIf /GF /c
# ADD BASE MTL /nologo /D "NDEBUG" /mktyplib203 /o "NUL" /win32
# ADD MTL /nologo /D "NDEBUG" /mktyplib203 /o "NUL" /win32
# ADD BASE RSC /l 0x409 /d "NDEBUG"
# ADD RSC /l 0x409 /d "NDEBUG" /d OVERRIDE_BUILDFLAGS=1
BSC32=bscmake.exe
# ADD BASE BSC32 /nologo
# ADD BSC32 /nologo
LINK32=link.exe
# ADD BASE LINK32 /nologo /machine:IX86
# ADD LINK32 int64.lib ntoskrnl.lib hal.lib /nologo /base:"0x10000" /version:4.0 /entry:"DriverEntry" /pdb:none /machine:IX86 /nodefaultlib /out:"..\..\..\Build\Win32\Release\PGPdisk.sys" /libpath:"$(NT4DDKROOT)\lib\i386\checked" /libpath:"e:\NTDDK\libchk\i386\\" /driver /IGNORE:4001,4037,4039,4065,4070,4078,4087,4089,4096 /MERGE:_PAGE=PAGE /MERGE:_TEXT=.text /SECTION:INIT,d /MERGE:.rdata=.text /align:0x20 /osversion:4.00 /subsystem:native /ignore:4089

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

# PROP BASE Use_MFC 0
# PROP BASE Use_Debug_Libraries 1
# PROP BASE Output_Dir "Debug"
# PROP BASE Intermediate_Dir "Debug"
# PROP BASE Target_Dir ""
# PROP Use_MFC 0
# PROP Use_Debug_Libraries 1
# PROP Output_Dir "Debug"
# PROP Intermediate_Dir "Debug"
# PROP Ignore_Export_Lib 1
# PROP Target_Dir ""
# ADD BASE CPP /nologo /Gz /W3 /Zi /Od /D "WIN32" /D "_DEBUG" /D "_WINDOWS" /YX /FD /c
# ADD CPP /nologo /Gz /W3 /WX /Zi /Oi /I "$(NT4DDKROOT)\inc" /I "$(NT4DDKROOT)\inc\ddk" /I "..\..\..\libs2\pfl\common" /I "..\..\..\libs2\pfl\common\classes" /I "..\..\..\libs2\pfl\win32" /I "..\..\..\libs2\pfl\win32\classes\drvNT" /I "..\..\..\libs2\pgpsdk\pub\include" /I "..\..\..\libs2\pgpsdk\win32\pub\include" /I "..\..\shared" /I "..\..\shared\disk" /I "..\..\shared\disk\NativeCryptoModule" /I "..\..\shared\win32" /I "..\..\include" /I "..\shared" /D "_DEBUG" /D _WIN32_WINNT=0x0400 /D DBG=1 /D FPO=0 /D "DEBUG" /D PGP_DEBUG=1 /D WIN32=100 /D "STD_CALL" /D "_WINDOWS" /D CONDITION_HANDLING=1 /D NT_UP=1 /D NT_INST=0 /D _NT1X_=100 /D WINNT=1 /D WIN32_LEAN_AND_MEAN=1 /D DEVL=1 /D "NDEBUG" /D _DLL=1 /D _X86_=1 /D _MSC_VER=6000 /D "PGP_WIN32" /D "PGP_DRIVERNT" /D _CRTIMP="" /D OVERRIDE_BUILDFLAGS=1 /FR /YX"pgpClassesConfig.h" /FD /I /Zel -cbstring /QIfdiv- /QIf /GF /c
# SUBTRACT CPP /Gy /X
# ADD BASE MTL /nologo /D "_DEBUG" /mktyplib203 /o "NUL" /win32
# ADD MTL /nologo /D "_DEBUG" /mktyplib203 /o "NUL" /win32
# ADD BASE RSC /l 0x409 /d "_DEBUG"
# ADD RSC /l 0x409 /d "_DEBUG" /d OVERRIDE_BUILDFLAGS=1
BSC32=bscmake.exe
# ADD BASE BSC32 /nologo
# ADD BSC32 /nologo
LINK32=link.exe
# ADD BASE LINK32 /nologo /machine:IX86
# ADD LINK32 int64.lib ntoskrnl.lib hal.lib /nologo /base:"0x10000" /version:4.0 /entry:"DriverEntry" /incremental:no /debug /debugtype:both /machine:IX86 /nodefaultlib /out:"..\..\..\Build\Win32\Debug\PGPdisk.sys" /libpath:"$(NT4DDKROOT)\lib\i386\checked" /libpath:"e:\NTDDK\libchk\i386\\" /driver /IGNORE:4001,4037,4039,4065,4078,4087,4089,4096 /MERGE:_PAGE=PAGE /MERGE:_TEXT=.text /SECTION:INIT,d /MERGE:.rdata=.text /align:0x20 /osversion:4.00 /subsystem:native
# SUBTRACT LINK32 /pdb:none

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

# PROP BASE Use_MFC 0
# PROP BASE Use_Debug_Libraries 1
# PROP BASE Output_Dir "PGPdiskDriverNT___Win32_DebugWin2k"
# PROP BASE Intermediate_Dir "PGPdiskDriverNT___Win32_DebugWin2k"
# PROP BASE Ignore_Export_Lib 0
# PROP BASE Target_Dir ""
# PROP Use_MFC 0
# PROP Use_Debug_Libraries 1
# PROP Output_Dir "DebugWin2k"
# PROP Intermediate_Dir "DebugWin2k"
# PROP Ignore_Export_Lib 0
# PROP Target_Dir ""
# ADD BASE CPP /nologo /Gz /W3 /WX /Z7 /Oi /Gy /I "$(NT5DDKROOT)\inc" /I "$(NT5DDKROOT)\inc\ddk" /I "PGPdiskDriverNT\Source" /I "SharedAll" /I "SharedDriver" /I "..\..\..\..\libs2\pfl\common" /I "..\..\..\..\libs2\pfl\win32" /I "..\..\..\..\libs2\pfl\win32\PGPutil\shared" /I "SharedAll\NativeCryptoModule" /FI"$(BASEDIR)\inc\warning.h" /D WIN32=100 /D "_DEBUG" /D "STD_CALL" /D "_WINDOWS" /D CONDITION_HANDLING=1 /D NT_UP=1 /D NT_INST=0 /D _NT1X_=100 /D WINNT=1 /D _WIN32_WINNT=0x0400 /D WIN32_LEAN_AND_MEAN=1 /D DBG=1 /D DEVL=1 /D FPO=0 /D "NDEBUG" /D _DLL=1 /D _X86_=1 /D _MSC_VER=6000 /D "DEBUG" /D PGP_DEBUG=1 /D "PGPDISK_NTKERNELMODE" /D "PGP_WIN32" /D _CRTIMP="" /YX"Required.h" /FD /I /Zel -cbstring /QIfdiv- /QIf /GF /c
# SUBTRACT BASE CPP /X
# ADD CPP /nologo /Gz /W3 /WX /Zi /Oi /I "$(NT5DDKROOT)\inc" /I "$(NT5DDKROOT)\inc\ddk" /I "..\..\..\libs2\pfl\common" /I "..\..\..\libs2\pfl\common\classes" /I "..\..\..\libs2\pfl\win32" /I "..\..\..\libs2\pfl\win32\classes\drvNT" /I "..\..\..\libs2\pgpsdk\pub\include" /I "..\..\..\libs2\pgpsdk\win32\pub\include" /I "..\..\shared" /I "..\..\shared\disk" /I "..\..\shared\disk\NativeCryptoModule" /I "..\..\shared\win32" /I "..\..\include" /I "..\shared" /D "_DEBUG" /D _WIN32_WINNT=0x0500 /D DBG=1 /D FPO=0 /D "DEBUG" /D PGP_DEBUG=1 /D WIN32=100 /D "STD_CALL" /D "_WINDOWS" /D CONDITION_HANDLING=1 /D NT_UP=1 /D NT_INST=0 /D _NT1X_=100 /D WINNT=1 /D WIN32_LEAN_AND_MEAN=1 /D DEVL=1 /D "NDEBUG" /D _DLL=1 /D _X86_=1 /D _MSC_VER=6000 /D "PGP_WIN32" /D "PGP_DRIVERNT" /D _CRTIMP="" /Fr /YX"pgpClassesConfig.h" /FD /I /Zel -cbstring /QIfdiv- /QIf /GF /c
# SUBTRACT CPP /Gy
# ADD BASE MTL /nologo /D "_DEBUG" /mktyplib203 /o "NUL" /win32
# ADD MTL /nologo /D "_DEBUG" /mktyplib203 /o "NUL" /win32
# ADD BASE RSC /l 0x409 /i "$(BASEDIR)\inc" /i "..\..\.." /i "." /d "_DEBUG"
# ADD RSC /l 0x409 /d "_DEBUG"
BSC32=bscmake.exe
# ADD BASE BSC32 /nologo
# ADD BSC32 /nologo
LINK32=link.exe
# ADD BASE LINK32 int64.lib ntoskrnl.lib hal.lib /nologo /base:"0x10000" /version:4.0 /entry:"DriverEntry" /pdb:none /debug /debugtype:both /machine:IX86 /nodefaultlib /out:"PGPdiskDriverNT\Debug\PGPdisk.sys" /libpath:"$(NT5DDKROOT)\libchk\i386" /driver /debug:notmapped,FULL /IGNORE:4001,4037,4039,4065,4078,4087,4089,4096 /MERGE:_PAGE=PAGE /MERGE:_TEXT=.text /SECTION:INIT,d /MERGE:.rdata=.text /FULLBUILD /RELEASE /FORCE:MULTIPLE /OPT:REF /OPTIDATA /align:0x20 /osversion:4.00 /subsystem:native
# ADD LINK32 int64.lib ntoskrnl.lib hal.lib /nologo /base:"0x10000" /version:5.0 /entry:"DriverEntry" /incremental:no /debug /debugtype:both /machine:IX86 /nodefaultlib /out:"..\..\..\Build\Win32\DebugWin2k\PGPdisk.sys" /libpath:"$(NT5DDKROOT)\libchk\i386" /driver /IGNORE:4001,4037,4039,4065,4078,4087,4089,4096 /MERGE:_PAGE=PAGE /MERGE:_TEXT=.text /SECTION:INIT,d /MERGE:.rdata=.text /align:0x20 /osversion:5.00 /subsystem:native
# SUBTRACT LINK32 /pdb:none

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

# PROP BASE Use_MFC 0
# PROP BASE Use_Debug_Libraries 0
# PROP BASE Output_Dir "PGPdiskDriverNT___Win32_ReleaseWin2k"
# PROP BASE Intermediate_Dir "PGPdiskDriverNT___Win32_ReleaseWin2k"
# PROP BASE Ignore_Export_Lib 0
# PROP BASE Target_Dir ""
# PROP Use_MFC 0
# PROP Use_Debug_Libraries 0
# PROP Output_Dir "ReleaseWin2k"
# PROP Intermediate_Dir "ReleaseWin2k"
# PROP Ignore_Export_Lib 0
# PROP Target_Dir ""
# ADD BASE CPP /nologo /Gz /W3 /WX /O2 /Oy- /I "$(BASEDIR)\inc" /I "PGPdiskDriverNT\Source" /I "SharedAll" /I "SharedDriver" /I "..\..\..\..\libs2\pfl\common" /I "..\..\..\..\libs2\pfl\win32" /I "..\..\..\..\libs2\pfl\win32\PGPutil\shared" /I "SharedAll\NativeCryptoModule" /FI"$(BASEDIR)\inc\warning.h" /D WIN32=100 /D "STD_CALL" /D "_WINDOWS" /D CONDITION_HANDLING=1 /D NT_UP=1 /D NT_INST=0 /D _NT1X_=100 /D WINNT=1 /D _WIN32_WINNT=0x0400 /D WIN32_LEAN_AND_MEAN=1 /D DEVL=1 /D FPO=1 /D "_IDWBUILD" /D "NDEBUG" /D _DLL=1 /D _X86_=1 /D $(CPU)=1 /D _MSC_VER=6000 /D PGP_DEBUG=0 /D "PGPDISK_NTKERNELMODE" /D "PGP_WIN32" /D _CRTIMP="" /YX"Required.h" /Oxs /Zel -cbstring /QIfdiv- /QIf /GF /c
# ADD CPP /nologo /Gz /W3 /WX /O2 /Oy- /I "$(NT5DDKROOT)\inc" /I "$(NT5DDKROOT)\inc\ddk" /I "..\..\..\libs2\pfl\common" /I "..\..\..\libs2\pfl\common\classes" /I "..\..\..\libs2\pfl\win32" /I "..\..\..\libs2\pfl\win32\classes\drvNT" /I "..\..\..\libs2\pgpsdk\pub\include" /I "..\..\..\libs2\pgpsdk\win32\pub\include" /I "..\..\shared" /I "..\..\shared\disk" /I "..\..\shared\disk\NativeCryptoModule" /I "..\..\shared\win32" /I "..\..\include" /I "..\shared" /D _WIN32_WINNT=0x0500 /D FPO=1 /D "_IDWBUILD" /D $(CPU)=1 /D PGP_DEBUG=0 /D WIN32=100 /D "STD_CALL" /D "_WINDOWS" /D CONDITION_HANDLING=1 /D NT_UP=1 /D NT_INST=0 /D _NT1X_=100 /D WINNT=1 /D WIN32_LEAN_AND_MEAN=1 /D DEVL=1 /D "NDEBUG" /D _DLL=1 /D _X86_=1 /D _MSC_VER=6000 /D "PGP_WIN32" /D "PGP_DRIVERNT" /D _CRTIMP="" /YX"pgpClassesConfig.h" /Oxs /Zel -cbstring /QIfdiv- /QIf /GF /c
# ADD BASE MTL /nologo /D "NDEBUG" /mktyplib203 /o "NUL" /win32
# ADD MTL /nologo /D "NDEBUG" /mktyplib203 /o "NUL" /win32
# ADD BASE RSC /l 0x409 /i "$(BASEDIR)\inc" /i "..\..\.." /i "." /d "NDEBUG"
# ADD RSC /l 0x409 /d "NDEBUG"
BSC32=bscmake.exe
# ADD BASE BSC32 /nologo
# ADD BSC32 /nologo
LINK32=link.exe
# ADD BASE LINK32 int64.lib ntoskrnl.lib hal.lib /nologo /base:"0x10000" /version:4.0 /entry:"DriverEntry" /pdb:none /debug /debugtype:coff /machine:IX86 /nodefaultlib /out:"PGPdiskDriverNT\Release\PGPdisk.sys" /libpath:"$(BASEDIR)\lib\i386\free" /driver /debug:notmapped,MINIMAL /IGNORE:4001,4037,4039,4065,4070,4078,4087,4089,4096 /MERGE:_PAGE=PAGE /MERGE:_TEXT=.text /SECTION:INIT,d /MERGE:.rdata=.text /FULLBUILD /RELEASE /FORCE:MULTIPLE /OPT:REF /OPTIDATA /align:0x20 /osversion:4.00 /subsystem:native /ignore:4089
# ADD LINK32 int64.lib ntoskrnl.lib hal.lib /nologo /base:"0x10000" /version:5.0 /entry:"DriverEntry" /pdb:none /machine:IX86 /nodefaultlib /out:"..\..\..\Build\Win32\ReleaseWin2k\PGPdisk.sys" /libpath:"$(NT5DDKROOT)\libfre\i386" /driver /IGNORE:4001,4037,4039,4065,4070,4078,4087,4089,4096 /MERGE:_PAGE=PAGE /MERGE:_TEXT=.text /SECTION:INIT,d /MERGE:.rdata=.text /align:0x20 /osversion:5.00 /subsystem:native /ignore:4089

!ENDIF 

# Begin Target

# Name "PGPdiskDriverNT - Win32 Release"
# Name "PGPdiskDriverNT - Win32 Debug"
# Name "PGPdiskDriverNT - Win32 DebugWin2k"
# Name "PGPdiskDriverNT - Win32 ReleaseWin2k"
# Begin Group "PGPdiskDriverNT Source"

# PROP Default_Filter ".c;.cpp"
# Begin Group "h"

# PROP Default_Filter "h"
# Begin Source File

SOURCE=.\Source\CDeviceCache.h
# End Source File
# Begin Source File

SOURCE=.\Source\CDiskInactivityImpDrvNT.h
# End Source File
# Begin Source File

SOURCE=.\Source\CDriverImpFactoryDrvNT.h
# End Source File
# Begin Source File

SOURCE=.\Source\CDriverSubsystemsDrvNT.h
# End Source File
# Begin Source File

SOURCE=.\Source\CInterfaceImpDrvNT.h
# End Source File
# Begin Source File

SOURCE=.\Source\CMemoryLockerImpDrvNT.h
# End Source File
# Begin Source File

SOURCE=.\Source\CPGPdiskDriverImpDrvNT.h
# End Source File
# Begin Source File

SOURCE=.\Source\CPGPdiskHandlerImpDrvNT.h
# End Source File
# Begin Source File

SOURCE=.\Source\CPGPdiskImpDrvNT.h
# End Source File
# Begin Source File

SOURCE=.\Source\CVolumeImpDrvNT.h
# End Source File
# Begin Source File

SOURCE=.\Source\DriverMain.h
# End Source File
# Begin Source File

SOURCE=.\Source\Resource.h
# End Source File
# Begin Source File

SOURCE=.\Source\UConstantNamesDrvNT.h
# End Source File
# Begin Source File

SOURCE=.\Source\UMessageLog.h
# End Source File
# End Group
# Begin Source File

SOURCE=.\Source\CDeviceCache.cpp
DEP_CPP_CDEVI=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CArray.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CList.h"\
	"..\..\..\libs2\pfl\common\classes\CLookasideList.h"\
	"..\..\..\libs2\pfl\common\classes\CMutex.h"\
	"..\..\..\libs2\pfl\common\classes\CPFLImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CRMWOLock.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CSemaphore.h"\
	"..\..\..\libs2\pfl\common\classes\CSpinLock.h"\
	"..\..\..\libs2\pfl\common\classes\CString.h"\
	"..\..\..\libs2\pfl\common\classes\CSubsystem.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CDevice.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CIrp.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CUnicodeString.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	".\Source\CDeviceCache.h"\
	
NODEP_CPP_CDEVI=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=.\Source\CDiskInactivityImpDrvNT.cpp
DEP_CPP_CDISK=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CArray.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CImp.h"\
	"..\..\..\libs2\pfl\common\classes\CImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CSubsystem.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CDevice.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CIrp.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CUnicodeString.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	"..\..\..\libs2\pgpsdk\win32\pub\include\PGPsdkDriver.h"\
	"..\shared\CDiskInactivity.h"\
	"..\shared\CDiskInactivityImp.h"\
	"..\shared\CDriverImpFactory.h"\
	".\Source\CDiskInactivityImpDrvNT.h"\
	
NODEP_CPP_CDISK=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=.\Source\CDriverImpFactoryDrvNT.cpp
DEP_CPP_CDRIV=\
	"..\..\..\..\..\inc\devioctl.h"\
	"..\..\..\..\..\inc\ntdddisk.h"\
	"..\..\..\..\..\inc\ntddstor.h"\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CArray.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CFile.h"\
	"..\..\..\libs2\pfl\common\classes\CImp.h"\
	"..\..\..\libs2\pfl\common\classes\CImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CList.h"\
	"..\..\..\libs2\pfl\common\classes\CLookasideList.h"\
	"..\..\..\libs2\pfl\common\classes\CMutex.h"\
	"..\..\..\libs2\pfl\common\classes\CPFLImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CRMWOLock.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CSemaphore.h"\
	"..\..\..\libs2\pfl\common\classes\CSpinLock.h"\
	"..\..\..\libs2\pfl\common\classes\CString.h"\
	"..\..\..\libs2\pfl\common\classes\CSubsystem.h"\
	"..\..\..\libs2\pfl\common\classes\CThread.h"\
	"..\..\..\libs2\pfl\common\classes\CTimer.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\classes\UString.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CDevice.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CIrp.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CSecurityToken.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CUnicodeString.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	"..\..\..\libs2\pgpsdk\pub\include\pgppubtypes.h"\
	"..\..\..\libs2\pgpsdk\win32\pub\include\pgpconfig.h"\
	"..\..\..\libs2\pgpsdk\win32\pub\include\PGPsdkDriver.h"\
	"..\..\shared\disk\CCipherContext.h"\
	"..\..\shared\disk\Crypto.h"\
	"..\..\shared\disk\DriverAPI.h"\
	"..\..\shared\disk\pgpdiskbase.h"\
	"..\..\shared\disk\pgpdiskpubtypes.h"\
	"..\shared\CDiskInactivity.h"\
	"..\shared\CDiskInactivityImp.h"\
	"..\shared\CDriverImpFactory.h"\
	"..\shared\CInterface.h"\
	"..\shared\CInterfaceImp.h"\
	"..\shared\CMemoryLocker.h"\
	"..\shared\CMemoryLockerImp.h"\
	"..\shared\CPGPdisk.h"\
	"..\shared\CPGPdiskDriver.h"\
	"..\shared\CPGPdiskDriverImp.h"\
	"..\shared\CPGPdiskHandlerImp.h"\
	"..\shared\CPGPdiskImp.h"\
	"..\shared\CVolume.h"\
	"..\shared\CVolumeImp.h"\
	".\Source\CDiskInactivityImpDrvNT.h"\
	".\Source\CDriverImpFactoryDrvNT.h"\
	".\Source\CInterfaceImpDrvNT.h"\
	".\Source\CMemoryLockerImpDrvNT.h"\
	".\Source\CPGPdiskDriverImpDrvNT.h"\
	".\Source\CPGPdiskHandlerImpDrvNT.h"\
	".\Source\CPGPdiskImpDrvNT.h"\
	".\Source\CVolumeImpDrvNT.h"\
	
NODEP_CPP_CDRIV=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=.\Source\CDriverSubsystemsDrvNT.cpp
DEP_CPP_CDRIVE=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CArray.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CList.h"\
	"..\..\..\libs2\pfl\common\classes\CLookasideList.h"\
	"..\..\..\libs2\pfl\common\classes\CMutex.h"\
	"..\..\..\libs2\pfl\common\classes\CPFLImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CRMWOLock.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CSemaphore.h"\
	"..\..\..\libs2\pfl\common\classes\CSpinLock.h"\
	"..\..\..\libs2\pfl\common\classes\CSubsystem.h"\
	"..\..\..\libs2\pfl\common\classes\CSubsystems.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	"..\shared\CDriverSubsystems.h"\
	".\Source\CDeviceCache.h"\
	".\Source\CDriverSubsystemsDrvNT.h"\
	
NODEP_CPP_CDRIVE=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=.\Source\CInterfaceImpDrvNT.cpp
DEP_CPP_CINTE=\
	"..\..\..\..\..\inc\devioctl.h"\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CArray.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CImp.h"\
	"..\..\..\libs2\pfl\common\classes\CImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CSubsystem.h"\
	"..\..\..\libs2\pfl\common\classes\CSubsystems.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CDevice.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CIrp.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CUnicodeString.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	"..\..\..\libs2\pgpsdk\pub\include\pgppubtypes.h"\
	"..\..\..\libs2\pgpsdk\win32\pub\include\pgpconfig.h"\
	"..\..\shared\disk\DriverAPI.h"\
	"..\..\shared\disk\pgpdiskbase.h"\
	"..\..\shared\disk\pgpdiskpubtypes.h"\
	"..\shared\CDriverImpFactory.h"\
	"..\shared\CDriverSubsystems.h"\
	"..\shared\CInterface.h"\
	"..\shared\CInterfaceImp.h"\
	".\Source\CDriverSubsystemsDrvNT.h"\
	".\Source\CInterfaceImpDrvNT.h"\
	".\Source\DriverMain.h"\
	
NODEP_CPP_CINTE=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=.\Source\CMemoryLockerImpDrvNT.cpp
DEP_CPP_CMEMO=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CArray.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CImp.h"\
	"..\..\..\libs2\pfl\common\classes\CImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CList.h"\
	"..\..\..\libs2\pfl\common\classes\CLookasideList.h"\
	"..\..\..\libs2\pfl\common\classes\CMutex.h"\
	"..\..\..\libs2\pfl\common\classes\CPFLImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CRMWOLock.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CSemaphore.h"\
	"..\..\..\libs2\pfl\common\classes\CSpinLock.h"\
	"..\..\..\libs2\pfl\common\classes\CSubsystem.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\classes\UDebug.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	"..\shared\CDriverImpFactory.h"\
	"..\shared\CMemoryLocker.h"\
	"..\shared\CMemoryLockerImp.h"\
	".\Source\CMemoryLockerImpDrvNT.h"\
	
NODEP_CPP_CMEMO=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=.\Source\CPGPdiskDriverImpDrvNT.cpp
DEP_CPP_CPGPD=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CArray.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CImp.h"\
	"..\..\..\libs2\pfl\common\classes\CImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CSubsystem.h"\
	"..\..\..\libs2\pfl\common\classes\CSubsystems.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\classes\UDebug.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CDevice.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CIrp.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CUnicodeString.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	"..\shared\CDriverImpFactory.h"\
	"..\shared\CDriverSubsystems.h"\
	"..\shared\CPGPdiskDriver.h"\
	"..\shared\CPGPdiskDriverImp.h"\
	".\Source\CDriverSubsystemsDrvNT.h"\
	".\Source\CPGPdiskDriverImpDrvNT.h"\
	".\Source\DriverMain.h"\
	".\Source\UMessageLog.h"\
	
NODEP_CPP_CPGPD=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=.\Source\CPGPdiskHandlerImpDrvNT.cpp
DEP_CPP_CPGPDI=\
	"..\..\..\..\..\inc\devioctl.h"\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CArray.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CImp.h"\
	"..\..\..\libs2\pfl\common\classes\CImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CList.h"\
	"..\..\..\libs2\pfl\common\classes\CLookasideList.h"\
	"..\..\..\libs2\pfl\common\classes\CMutex.h"\
	"..\..\..\libs2\pfl\common\classes\CPFLImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CRMWOLock.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CSemaphore.h"\
	"..\..\..\libs2\pfl\common\classes\CSpinLock.h"\
	"..\..\..\libs2\pfl\common\classes\CThread.h"\
	"..\..\..\libs2\pfl\common\classes\CTimer.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CDevice.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CIrp.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CUnicodeString.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	"..\..\..\libs2\pgpsdk\pub\include\pgppubtypes.h"\
	"..\..\..\libs2\pgpsdk\win32\pub\include\pgpconfig.h"\
	"..\..\shared\disk\Crypto.h"\
	"..\..\shared\disk\DriverAPI.h"\
	"..\..\shared\disk\pgpdiskbase.h"\
	"..\..\shared\disk\pgpdiskpubtypes.h"\
	"..\shared\CDriverImpFactory.h"\
	"..\shared\CPGPdisk.h"\
	"..\shared\CPGPdiskHandlerImp.h"\
	".\Source\CPGPdiskHandlerImpDrvNT.h"\
	
NODEP_CPP_CPGPDI=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=.\Source\CPGPdiskImpDrvNT.cpp
DEP_CPP_CPGPDIS=\
	"..\..\..\..\..\inc\devioctl.h"\
	"..\..\..\..\..\inc\ntdddisk.h"\
	"..\..\..\..\..\inc\ntddstor.h"\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CArray.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CFile.h"\
	"..\..\..\libs2\pfl\common\classes\CImp.h"\
	"..\..\..\libs2\pfl\common\classes\CImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CList.h"\
	"..\..\..\libs2\pfl\common\classes\CLookasideList.h"\
	"..\..\..\libs2\pfl\common\classes\CMutex.h"\
	"..\..\..\libs2\pfl\common\classes\CPFLImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CRMWOLock.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CSemaphore.h"\
	"..\..\..\libs2\pfl\common\classes\CSpinLock.h"\
	"..\..\..\libs2\pfl\common\classes\CString.h"\
	"..\..\..\libs2\pfl\common\classes\CSubsystem.h"\
	"..\..\..\libs2\pfl\common\classes\CSubsystems.h"\
	"..\..\..\libs2\pfl\common\classes\CThread.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\classes\UDebug.h"\
	"..\..\..\libs2\pfl\common\classes\UString.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CDevice.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CIrp.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CSecurityToken.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CUnicodeString.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	"..\..\..\libs2\pgpsdk\pub\include\pgppubtypes.h"\
	"..\..\..\libs2\pgpsdk\win32\pub\include\pgpconfig.h"\
	"..\..\shared\disk\CCipherContext.h"\
	"..\..\shared\disk\Crypto.h"\
	"..\..\shared\disk\DriverAPI.h"\
	"..\..\shared\disk\pgpdiskbase.h"\
	"..\..\shared\disk\pgpdiskpubtypes.h"\
	"..\..\shared\disk\UConstantNames.h"\
	"..\shared\CDriverImpFactory.h"\
	"..\shared\CDriverSubsystems.h"\
	"..\shared\CPGPdisk.h"\
	"..\shared\CPGPdiskImp.h"\
	"..\shared\CVolume.h"\
	".\Source\CDeviceCache.h"\
	".\Source\CDriverSubsystemsDrvNT.h"\
	".\Source\CPGPdiskImpDrvNT.h"\
	".\Source\UConstantNamesDrvNT.h"\
	".\Source\UMessageLog.h"\
	
NODEP_CPP_CPGPDIS=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=.\Source\CVolumeImpDrvNT.cpp
DEP_CPP_CVOLU=\
	"..\..\..\..\..\inc\devioctl.h"\
	"..\..\..\..\..\inc\mountmgr.h"\
	"..\..\..\..\..\inc\ntdddisk.h"\
	"..\..\..\..\..\inc\ntddstor.h"\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CArray.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CImp.h"\
	"..\..\..\libs2\pfl\common\classes\CImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CList.h"\
	"..\..\..\libs2\pfl\common\classes\CLookasideList.h"\
	"..\..\..\libs2\pfl\common\classes\CMutex.h"\
	"..\..\..\libs2\pfl\common\classes\CPFLImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CRMWOLock.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CSemaphore.h"\
	"..\..\..\libs2\pfl\common\classes\CSpinLock.h"\
	"..\..\..\libs2\pfl\common\classes\CString.h"\
	"..\..\..\libs2\pfl\common\classes\CSubsystem.h"\
	"..\..\..\libs2\pfl\common\classes\CSubsystems.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CDevice.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CEvent.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CIrp.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CUnicodeString.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\FsctlCodes.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	"..\..\..\libs2\pgpsdk\pub\include\pgppubtypes.h"\
	"..\..\..\libs2\pgpsdk\win32\pub\include\pgpconfig.h"\
	"..\..\shared\disk\DriverAPI.h"\
	"..\..\shared\disk\pgpdiskbase.h"\
	"..\..\shared\disk\pgpdiskpubtypes.h"\
	"..\shared\CDriverImpFactory.h"\
	"..\shared\CDriverSubsystems.h"\
	"..\shared\CVolume.h"\
	"..\shared\CVolumeImp.h"\
	".\Source\CDeviceCache.h"\
	".\Source\CDriverSubsystemsDrvNT.h"\
	".\Source\CVolumeImpDrvNT.h"\
	".\Source\DriverMain.h"\
	
NODEP_CPP_CVOLU=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=.\Source\DriverMain.cpp
DEP_CPP_DRIVE=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CArray.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CPFLImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CSubsystems.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\classes\UDebug.h"\
	"..\..\..\libs2\pfl\common\classes\UStaticCpp.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CPFLImpFactoryDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CUnicodeString.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	"..\shared\CDriverImpFactory.h"\
	"..\shared\CDriverSubsystems.h"\
	".\Source\CDriverImpFactoryDrvNT.h"\
	".\Source\CDriverSubsystemsDrvNT.h"\
	".\Source\DriverMain.h"\
	".\Source\UMessageLog.h"\
	
NODEP_CPP_DRIVE=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=.\Source\UConstantNamesDrvNT.cpp
DEP_CPP_UCONS=\
	"..\..\..\..\..\inc\devioctl.h"\
	"..\..\..\..\..\inc\ntdddisk.h"\
	"..\..\..\..\..\inc\ntddstor.h"\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	"..\..\..\libs2\pgpsdk\pub\include\pgppubtypes.h"\
	"..\..\..\libs2\pgpsdk\win32\pub\include\pgpconfig.h"\
	"..\..\shared\disk\DriverAPI.h"\
	"..\..\shared\disk\pgpdiskbase.h"\
	"..\..\shared\disk\pgpdiskpubtypes.h"\
	"..\..\shared\disk\UConstantNames.h"\
	".\Source\UConstantNamesDrvNT.h"\
	
NODEP_CPP_UCONS=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=.\Source\UMessageLog.cpp
DEP_CPP_UMESS=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CArray.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CString.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\UDebug.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CUnicodeString.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	".\PGPdiskMessages.h"\
	".\Source\DriverMain.h"\
	".\Source\UMessageLog.h"\
	
NODEP_CPP_UMESS=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# End Group
# Begin Group "PGPdiskDriver Source"

# PROP Default_Filter ""
# Begin Group "h No. 1"

# PROP Default_Filter "h"
# Begin Source File

SOURCE=..\shared\CDiskInactivity.h
# End Source File
# Begin Source File

SOURCE=..\shared\CDiskInactivityImp.h
# End Source File
# Begin Source File

SOURCE=..\shared\CDriverImpFactory.h
# End Source File
# Begin Source File

SOURCE=..\shared\CDriverSubsystems.h
# End Source File
# Begin Source File

SOURCE=..\shared\CInterface.h
# End Source File
# Begin Source File

SOURCE=..\shared\CInterfaceImp.h
# End Source File
# Begin Source File

SOURCE=..\shared\CMemoryLocker.h
# End Source File
# Begin Source File

SOURCE=..\shared\CMemoryLockerImp.h
# End Source File
# Begin Source File

SOURCE=..\shared\CPGPdisk.h
# End Source File
# Begin Source File

SOURCE=..\shared\CPGPdiskDriver.h
# End Source File
# Begin Source File

SOURCE=..\shared\CPGPdiskDriverImp.h
# End Source File
# Begin Source File

SOURCE=..\shared\CPGPdiskHandler.h
# End Source File
# Begin Source File

SOURCE=..\shared\CPGPdiskHandlerImp.h
# End Source File
# Begin Source File

SOURCE=..\shared\CPGPdiskImp.h
# End Source File
# Begin Source File

SOURCE=..\shared\CVolume.h
# End Source File
# Begin Source File

SOURCE=..\shared\CVolumeImp.h
# End Source File
# Begin Source File

SOURCE=..\shared\SMappedMemory.h
# End Source File
# End Group
# Begin Source File

SOURCE=..\shared\CDiskInactivity.cpp
DEP_CPP_CDISKI=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CImp.h"\
	"..\..\..\libs2\pfl\common\classes\CImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CSubsystem.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	"..\..\..\libs2\pgpsdk\win32\pub\include\PGPsdkDriver.h"\
	"..\shared\CDiskInactivity.h"\
	"..\shared\CDiskInactivityImp.h"\
	"..\shared\CDriverImpFactory.h"\
	
NODEP_CPP_CDISKI=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\shared\CDiskInactivityImp.cpp
DEP_CPP_CDISKIN=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CImp.h"\
	"..\..\..\libs2\pfl\common\classes\CImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CSubsystem.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	"..\..\..\libs2\pgpsdk\win32\pub\include\PGPsdkDriver.h"\
	"..\shared\CDiskInactivity.h"\
	"..\shared\CDiskInactivityImp.h"\
	"..\shared\CDriverImpFactory.h"\
	
NODEP_CPP_CDISKIN=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\shared\CDriverImpFactory.cpp
DEP_CPP_CDRIVER=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	"..\shared\CDriverImpFactory.h"\
	
NODEP_CPP_CDRIVER=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\shared\CDriverSubsystems.cpp
DEP_CPP_CDRIVERS=\
	"..\..\..\..\..\inc\devioctl.h"\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CSubsystem.h"\
	"..\..\..\libs2\pfl\common\classes\CSubsystems.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	"..\..\..\libs2\pgpsdk\pub\include\pgppubtypes.h"\
	"..\..\..\libs2\pgpsdk\win32\pub\include\pgpconfig.h"\
	"..\..\shared\disk\DriverAPI.h"\
	"..\..\shared\disk\pgpdiskbase.h"\
	"..\..\shared\disk\pgpdiskpubtypes.h"\
	"..\shared\CDiskInactivity.h"\
	"..\shared\CDriverImpFactory.h"\
	"..\shared\CDriverSubsystems.h"\
	"..\shared\CInterface.h"\
	"..\shared\CMemoryLocker.h"\
	"..\shared\CPGPdiskDriver.h"\
	"..\shared\CPGPdiskHandler.h"\
	
NODEP_CPP_CDRIVERS=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\shared\CInterface.cpp
DEP_CPP_CINTER=\
	"..\..\..\..\..\inc\devioctl.h"\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CImp.h"\
	"..\..\..\libs2\pfl\common\classes\CImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CSubsystem.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	"..\..\..\libs2\pgpsdk\pub\include\pgppubtypes.h"\
	"..\..\..\libs2\pgpsdk\win32\pub\include\pgpconfig.h"\
	"..\..\shared\disk\DriverAPI.h"\
	"..\..\shared\disk\pgpdiskbase.h"\
	"..\..\shared\disk\pgpdiskpubtypes.h"\
	"..\shared\CDriverImpFactory.h"\
	"..\shared\CInterface.h"\
	"..\shared\CInterfaceImp.h"\
	
NODEP_CPP_CINTER=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\shared\CInterfaceImp.cpp
DEP_CPP_CINTERF=\
	"..\..\..\..\..\inc\devioctl.h"\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CImp.h"\
	"..\..\..\libs2\pfl\common\classes\CImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CSubsystem.h"\
	"..\..\..\libs2\pfl\common\classes\CSubsystems.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\classes\UDebug.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	"..\..\..\libs2\pgpsdk\pub\include\pgppubtypes.h"\
	"..\..\..\libs2\pgpsdk\win32\pub\include\pgpconfig.h"\
	"..\..\shared\disk\DriverAPI.h"\
	"..\..\shared\disk\pgpdiskbase.h"\
	"..\..\shared\disk\pgpdiskpubtypes.h"\
	"..\..\shared\disk\UConstantNames.h"\
	"..\shared\CDriverImpFactory.h"\
	"..\shared\CDriverSubsystems.h"\
	"..\shared\CInterface.h"\
	"..\shared\CInterfaceImp.h"\
	"..\shared\CMemoryLocker.h"\
	"..\shared\CPGPdiskHandler.h"\
	"..\shared\CVolume.h"\
	"..\shared\SMappedMemory.h"\
	
NODEP_CPP_CINTERF=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\shared\CMemoryLocker.cpp
DEP_CPP_CMEMOR=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CImp.h"\
	"..\..\..\libs2\pfl\common\classes\CImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CSubsystem.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	"..\shared\CDriverImpFactory.h"\
	"..\shared\CMemoryLocker.h"\
	"..\shared\CMemoryLockerImp.h"\
	
NODEP_CPP_CMEMOR=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\shared\CPGPdisk.cpp
DEP_CPP_CPGPDISK=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CArray.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CFile.h"\
	"..\..\..\libs2\pfl\common\classes\CImp.h"\
	"..\..\..\libs2\pfl\common\classes\CImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CList.h"\
	"..\..\..\libs2\pfl\common\classes\CMutex.h"\
	"..\..\..\libs2\pfl\common\classes\CPFLImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CString.h"\
	"..\..\..\libs2\pfl\common\classes\CThread.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\classes\UString.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	"..\..\..\libs2\pgpsdk\pub\include\pgppubtypes.h"\
	"..\..\..\libs2\pgpsdk\win32\pub\include\pgpconfig.h"\
	"..\..\shared\disk\CCipherContext.h"\
	"..\..\shared\disk\Crypto.h"\
	"..\..\shared\disk\pgpdiskbase.h"\
	"..\..\shared\disk\pgpdiskpubtypes.h"\
	"..\shared\CDriverImpFactory.h"\
	"..\shared\CPGPdisk.h"\
	"..\shared\CPGPdiskImp.h"\
	"..\shared\CVolume.h"\
	
NODEP_CPP_CPGPDISK=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\shared\CPGPdiskDriver.cpp
DEP_CPP_CPGPDISKD=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CImp.h"\
	"..\..\..\libs2\pfl\common\classes\CImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CSubsystem.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	"..\shared\CDriverImpFactory.h"\
	"..\shared\CPGPdiskDriver.h"\
	"..\shared\CPGPdiskDriverImp.h"\
	
NODEP_CPP_CPGPDISKD=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\shared\CPGPdiskHandler.cpp
DEP_CPP_CPGPDISKH=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CArray.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CImp.h"\
	"..\..\..\libs2\pfl\common\classes\CImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CList.h"\
	"..\..\..\libs2\pfl\common\classes\CLookasideList.h"\
	"..\..\..\libs2\pfl\common\classes\CMutex.h"\
	"..\..\..\libs2\pfl\common\classes\CPFLImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CRMWOLock.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CSemaphore.h"\
	"..\..\..\libs2\pfl\common\classes\CSpinLock.h"\
	"..\..\..\libs2\pfl\common\classes\CSubsystem.h"\
	"..\..\..\libs2\pfl\common\classes\CThread.h"\
	"..\..\..\libs2\pfl\common\classes\CTimer.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	"..\..\..\libs2\pgpsdk\pub\include\pgppubtypes.h"\
	"..\..\..\libs2\pgpsdk\win32\pub\include\pgpconfig.h"\
	"..\..\shared\disk\Crypto.h"\
	"..\..\shared\disk\pgpdiskbase.h"\
	"..\..\shared\disk\pgpdiskpubtypes.h"\
	"..\shared\CDriverImpFactory.h"\
	"..\shared\CPGPdisk.h"\
	"..\shared\CPGPdiskHandler.h"\
	"..\shared\CPGPdiskHandlerImp.h"\
	
NODEP_CPP_CPGPDISKH=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\shared\CPGPdiskHandlerImp.cpp
DEP_CPP_CPGPDISKHA=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CArray.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CImp.h"\
	"..\..\..\libs2\pfl\common\classes\CImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CList.h"\
	"..\..\..\libs2\pfl\common\classes\CLookasideList.h"\
	"..\..\..\libs2\pfl\common\classes\CMutex.h"\
	"..\..\..\libs2\pfl\common\classes\CPFLImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CRMWOLock.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CSemaphore.h"\
	"..\..\..\libs2\pfl\common\classes\CSpinLock.h"\
	"..\..\..\libs2\pfl\common\classes\CString.h"\
	"..\..\..\libs2\pfl\common\classes\CSubsystems.h"\
	"..\..\..\libs2\pfl\common\classes\CThread.h"\
	"..\..\..\libs2\pfl\common\classes\CTimer.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\classes\UString.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	"..\..\..\libs2\pgpsdk\pub\include\pgperrors.h"\
	"..\..\..\libs2\pgpsdk\pub\include\pgppubtypes.h"\
	"..\..\..\libs2\pgpsdk\win32\pub\include\pgpconfig.h"\
	"..\..\shared\disk\Crypto.h"\
	"..\..\shared\disk\pgpdiskbase.h"\
	"..\..\shared\disk\pgpdiskpubtypes.h"\
	"..\..\shared\pgpClientErrors.h"\
	"..\shared\CDriverImpFactory.h"\
	"..\shared\CDriverSubsystems.h"\
	"..\shared\CPGPdisk.h"\
	"..\shared\CPGPdiskHandlerImp.h"\
	
NODEP_CPP_CPGPDISKHA=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\shared\CPGPdiskImp.cpp
DEP_CPP_CPGPDISKI=\
	"..\..\..\..\..\inc\devioctl.h"\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CArray.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CFile.h"\
	"..\..\..\libs2\pfl\common\classes\CImp.h"\
	"..\..\..\libs2\pfl\common\classes\CImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CList.h"\
	"..\..\..\libs2\pfl\common\classes\CMutex.h"\
	"..\..\..\libs2\pfl\common\classes\CPFLImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CString.h"\
	"..\..\..\libs2\pfl\common\classes\CSubsystem.h"\
	"..\..\..\libs2\pfl\common\classes\CSubsystems.h"\
	"..\..\..\libs2\pfl\common\classes\CThread.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\classes\UDebug.h"\
	"..\..\..\libs2\pfl\common\classes\UMath.h"\
	"..\..\..\libs2\pfl\common\classes\UString.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	"..\..\..\libs2\pgpsdk\pub\include\pgperrors.h"\
	"..\..\..\libs2\pgpsdk\pub\include\pgppubtypes.h"\
	"..\..\..\libs2\pgpsdk\win32\pub\include\pgpconfig.h"\
	"..\..\shared\disk\CCipherContext.h"\
	"..\..\shared\disk\Crypto.h"\
	"..\..\shared\disk\DriverAPI.h"\
	"..\..\shared\disk\pgpdiskbase.h"\
	"..\..\shared\disk\pgpdiskpubtypes.h"\
	"..\..\shared\pgpClientErrors.h"\
	"..\shared\CDiskInactivity.h"\
	"..\shared\CDriverImpFactory.h"\
	"..\shared\CDriverSubsystems.h"\
	"..\shared\CPGPdisk.h"\
	"..\shared\CPGPdiskImp.h"\
	"..\shared\CVolume.h"\
	
NODEP_CPP_CPGPDISKI=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\shared\CVolume.cpp
DEP_CPP_CVOLUM=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CArray.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CImp.h"\
	"..\..\..\libs2\pfl\common\classes\CImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CString.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	"..\shared\CDriverImpFactory.h"\
	"..\shared\CVolume.h"\
	"..\shared\CVolumeImp.h"\
	
NODEP_CPP_CVOLUM=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# End Group
# Begin Group "PGPdisk Source"

# PROP Default_Filter ""
# Begin Group "NativeCryptoModule"

# PROP Default_Filter ""
# Begin Group "h No. 3"

# PROP Default_Filter "h"
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\CAES256Cipher.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\Cast5.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\Cast5Box.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\CCast5Cipher.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\CCipher.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\CTaxiCipher.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\CTwofishCipher.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\pgpDiskAES.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\pgpDiskAESBoxes.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\TwofishAES.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\TwofishPlatform.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\TwofishTable.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\UNativeCryptoModule.h
# End Source File
# End Group
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\CAES256Cipher.cpp
DEP_CPP_CAES2=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CArray.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CSecureObject.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	"..\..\..\libs2\pgpsdk\pub\include\pgperrors.h"\
	"..\..\..\libs2\pgpsdk\pub\include\pgppubtypes.h"\
	"..\..\..\libs2\pgpsdk\win32\pub\include\pgpconfig.h"\
	"..\..\shared\disk\CCRC32.h"\
	"..\..\shared\disk\Crypto.h"\
	"..\..\shared\disk\NativeCryptoModule\CAES256Cipher.h"\
	"..\..\shared\disk\NativeCryptoModule\CCipher.h"\
	"..\..\shared\disk\NativeCryptoModule\pgpDiskAES.h"\
	"..\..\shared\disk\NativeCryptoModule\pgpDiskAESBoxes.h"\
	"..\..\shared\disk\pgpdiskbase.h"\
	"..\..\shared\disk\pgpdiskpubtypes.h"\
	"..\..\shared\pgpClientErrors.h"\
	
NODEP_CPP_CAES2=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\Cast5.cpp
DEP_CPP_CAST5=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	"..\..\shared\disk\NativeCryptoModule\Cast5.h"\
	"..\..\shared\disk\NativeCryptoModule\Cast5Box.h"\
	
NODEP_CPP_CAST5=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\CCast5Cipher.cpp
DEP_CPP_CCAST=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CArray.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CSecureObject.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	"..\..\..\libs2\pgpsdk\pub\include\pgperrors.h"\
	"..\..\..\libs2\pgpsdk\pub\include\pgppubtypes.h"\
	"..\..\..\libs2\pgpsdk\win32\pub\include\pgpconfig.h"\
	"..\..\shared\disk\CCRC32.h"\
	"..\..\shared\disk\Crypto.h"\
	"..\..\shared\disk\NativeCryptoModule\Cast5.h"\
	"..\..\shared\disk\NativeCryptoModule\Cast5Box.h"\
	"..\..\shared\disk\NativeCryptoModule\CCast5Cipher.h"\
	"..\..\shared\disk\NativeCryptoModule\CCipher.h"\
	"..\..\shared\disk\pgpdiskbase.h"\
	"..\..\shared\disk\pgpdiskpubtypes.h"\
	"..\..\shared\pgpClientErrors.h"\
	
NODEP_CPP_CCAST=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\CTaxiCipher.cpp
DEP_CPP_CTAXI=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CArray.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CSecureObject.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	"..\..\..\libs2\pgpsdk\pub\include\pgperrors.h"\
	"..\..\..\libs2\pgpsdk\pub\include\pgppubtypes.h"\
	"..\..\..\libs2\pgpsdk\win32\pub\include\pgpconfig.h"\
	"..\..\shared\disk\CCRC32.h"\
	"..\..\shared\disk\Crypto.h"\
	"..\..\shared\disk\NativeCryptoModule\CCipher.h"\
	"..\..\shared\disk\NativeCryptoModule\CTaxiCipher.h"\
	"..\..\shared\disk\NativeCryptoModule\pgpDiskAES.h"\
	"..\..\shared\disk\NativeCryptoModule\pgpDiskAESBoxes.h"\
	"..\..\shared\disk\nativecryptomodule\taxicrypt.h"\
	"..\..\shared\disk\pgpdiskbase.h"\
	"..\..\shared\disk\pgpdiskpubtypes.h"\
	"..\..\shared\pgpClientErrors.h"\
	
NODEP_CPP_CTAXI=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\CTwofishCipher.cpp
DEP_CPP_CTWOF=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CArray.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CSecureObject.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	"..\..\..\libs2\pgpsdk\pub\include\pgppubtypes.h"\
	"..\..\..\libs2\pgpsdk\win32\pub\include\pgpconfig.h"\
	"..\..\shared\disk\CCRC32.h"\
	"..\..\shared\disk\Crypto.h"\
	"..\..\shared\disk\NativeCryptoModule\CCipher.h"\
	"..\..\shared\disk\NativeCryptoModule\CTwofishCipher.h"\
	"..\..\shared\disk\NativeCryptoModule\TwofishAES.h"\
	"..\..\shared\disk\NativeCryptoModule\TwofishPlatform.h"\
	"..\..\shared\disk\pgpdiskbase.h"\
	"..\..\shared\disk\pgpdiskpubtypes.h"\
	
NODEP_CPP_CTWOF=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\pgpDiskAES.c
DEP_CPP_PGPDI=\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	"..\..\..\libs2\pgpsdk\pub\include\pgppubtypes.h"\
	"..\..\..\libs2\pgpsdk\win32\pub\include\pgpconfig.h"\
	"..\..\shared\disk\NativeCryptoModule\pgpDiskAES.h"\
	"..\..\shared\disk\NativeCryptoModule\pgpDiskAESBoxes.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\Twofish.c
DEP_CPP_TWOFI=\
	"..\..\shared\disk\NativeCryptoModule\TwofishAES.h"\
	"..\..\shared\disk\NativeCryptoModule\TwofishPlatform.h"\
	"..\..\shared\disk\NativeCryptoModule\TwofishTable.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\Twofish86.asm

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

# Begin Custom Build
OutDir=.\Release
ProjDir=.
InputPath=..\..\shared\disk\NativeCryptoModule\Twofish86.asm

"$(Outdir)\Twofish86.obj" : $(SOURCE) "$(INTDIR)" "$(OUTDIR)"
	"$(NT4DDKROOT)\bin\ml.exe" -coff -Cx -WX -Zm -c -DMASM6 /Fo"$(Outdir)\Twofish86.obj" "$(ProjDir)\..\..\shared\disk\NativeCryptoModule\Twofish86.asm"

# End Custom Build

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

# Begin Custom Build
OutDir=.\Debug
ProjDir=.
InputPath=..\..\shared\disk\NativeCryptoModule\Twofish86.asm

"$(Outdir)\Twofish86.obj" : $(SOURCE) "$(INTDIR)" "$(OUTDIR)"
	"$(NT4DDKROOT)\bin\ml.exe" -coff -Cx -WX -Zi -Zd -Zm -c -DMASM6 -DDEBUG /Fo"$(Outdir)\Twofish86.obj" "$(ProjDir)\..\..\shared\disk\NativeCryptoModule\Twofish86.asm"

# End Custom Build

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

# Begin Custom Build
OutDir=.\DebugWin2k
ProjDir=.
InputPath=..\..\shared\disk\NativeCryptoModule\Twofish86.asm

"$(Outdir)\Twofish86.obj" : $(SOURCE) "$(INTDIR)" "$(OUTDIR)"
	"$(NT5DDKROOT)\bin\ml.exe" -coff -Cx -WX -Zi -Zm -c -DMASM6 -DDEBUG /Fo"$(Outdir)\Twofish86.obj" "$(ProjDir)\..\..\shared\disk\NativeCryptoModule\Twofish86.asm"

# End Custom Build

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

# Begin Custom Build
OutDir=.\ReleaseWin2k
ProjDir=.
InputPath=..\..\shared\disk\NativeCryptoModule\Twofish86.asm

"$(Outdir)\Twofish86.obj" : $(SOURCE) "$(INTDIR)" "$(OUTDIR)"
	"$(NT5DDKROOT)\bin\ml.exe" -coff -Cx -WX -Zm -c -DMASM6 /Fo"$(Outdir)\Twofish86.obj" "$(ProjDir)\..\..\shared\disk\NativeCryptoModule\Twofish86.asm"

# End Custom Build

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\TwofishCPUType.asm

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

# Begin Custom Build
OutDir=.\Release
ProjDir=.
InputPath=..\..\shared\disk\NativeCryptoModule\TwofishCPUType.asm

"$(Outdir)\TwofishCPUType.obj" : $(SOURCE) "$(INTDIR)" "$(OUTDIR)"
	"$(NT4DDKROOT)\bin\ml.exe" -coff -Cx -WX -Zm -c -DMASM6 /Fo"$(Outdir)\TwofishCPUType.obj" "$(ProjDir)\..\..\shared\disk\NativeCryptoModule\TwofishCPUType.asm"

# End Custom Build

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

# Begin Custom Build
OutDir=.\Debug
ProjDir=.
InputPath=..\..\shared\disk\NativeCryptoModule\TwofishCPUType.asm

"$(Outdir)\TwofishCPUType.obj" : $(SOURCE) "$(INTDIR)" "$(OUTDIR)"
	"$(NT4DDKROOT)\bin\ml.exe" -coff -Cx -WX -Zi -Zd -Zm -c -DMASM6 -DDEBUG /Fo"$(Outdir)\TwofishCPUType.obj" "$(ProjDir)\..\..\shared\disk\NativeCryptoModule\TwofishCPUType.asm"

# End Custom Build

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

# Begin Custom Build
OutDir=.\DebugWin2k
ProjDir=.
InputPath=..\..\shared\disk\NativeCryptoModule\TwofishCPUType.asm

"$(Outdir)\TwofishCPUType.obj" : $(SOURCE) "$(INTDIR)" "$(OUTDIR)"
	"$(NT5DDKROOT)\bin\ml.exe" -coff -Cx -WX -Zd -Zi -Zm -c -DMASM6 -DDEBUG /Fo"$(Outdir)\TwofishCPUType.obj" "$(ProjDir)\..\..\shared\disk\NativeCryptoModule\TwofishCPUType.asm"

# End Custom Build

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

# Begin Custom Build
OutDir=.\ReleaseWin2k
ProjDir=.
InputPath=..\..\shared\disk\NativeCryptoModule\TwofishCPUType.asm

"$(Outdir)\TwofishCPUType.obj" : $(SOURCE) "$(INTDIR)" "$(OUTDIR)"
	"$(NT5DDKROOT)\bin\ml.exe" -coff -Cx -WX -Zm -c -DMASM6 /Fo"$(Outdir)\TwofishCPUType.obj" "$(ProjDir)\..\..\shared\disk\NativeCryptoModule\TwofishCPUType.asm"

# End Custom Build

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\NativeCryptoModule\UNativeCryptoModule.cpp
DEP_CPP_UNATI=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CArray.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CSecureObject.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\UMath.h"\
	"..\..\..\libs2\pfl\common\classes\UString.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	"..\..\..\libs2\pgpsdk\pub\include\pgperrors.h"\
	"..\..\..\libs2\pgpsdk\pub\include\pgppubtypes.h"\
	"..\..\..\libs2\pgpsdk\win32\pub\include\pgpconfig.h"\
	"..\..\shared\disk\Crypto.h"\
	"..\..\shared\disk\CSHA.h"\
	"..\..\shared\disk\NativeCryptoModule\CAES256Cipher.h"\
	"..\..\shared\disk\NativeCryptoModule\CCast5Cipher.h"\
	"..\..\shared\disk\NativeCryptoModule\CCipher.h"\
	"..\..\shared\disk\NativeCryptoModule\CTaxiCipher.h"\
	"..\..\shared\disk\NativeCryptoModule\CTwofishCipher.h"\
	"..\..\shared\disk\NativeCryptoModule\pgpDiskAES.h"\
	"..\..\shared\disk\nativecryptomodule\taxicrypt.h"\
	"..\..\shared\disk\NativeCryptoModule\TwofishAES.h"\
	"..\..\shared\disk\NativeCryptoModule\TwofishPlatform.h"\
	"..\..\shared\disk\NativeCryptoModule\UNativeCryptoModule.h"\
	"..\..\shared\disk\pgpdiskbase.h"\
	"..\..\shared\disk\pgpdiskpubtypes.h"\
	"..\..\shared\disk\UCommonStrings.h"\
	"..\..\shared\pgpClientErrors.h"\
	
NODEP_CPP_UNATI=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# End Group
# Begin Group "h No. 2"

# PROP Default_Filter "h"
# Begin Source File

SOURCE=..\..\shared\disk\CCipherContext.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\CCRC32.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\Crypto.h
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

SOURCE=..\..\shared\pgpClientErrors.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\pgpDiskBase.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\pgpDiskPubTypes.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\UCommonStrings.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\UConstantNames.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\UCryptoFactory.h
# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\UFileSys.h
# End Source File
# End Group
# Begin Source File

SOURCE=..\..\shared\disk\CCipherContext.cpp
DEP_CPP_CCIPH=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CArray.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CSecureObject.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	"..\..\..\libs2\pgpsdk\pub\include\pgppubtypes.h"\
	"..\..\..\libs2\pgpsdk\win32\pub\include\pgpconfig.h"\
	"..\..\shared\disk\CCipherContext.h"\
	"..\..\shared\disk\Crypto.h"\
	"..\..\shared\disk\pgpdiskbase.h"\
	"..\..\shared\disk\pgpdiskpubtypes.h"\
	"..\..\shared\disk\UCryptoFactory.h"\
	
NODEP_CPP_CCIPH=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\CCRC32.cpp
DEP_CPP_CCRC3=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	"..\..\shared\disk\CCRC32.h"\
	
NODEP_CPP_CCRC3=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\CSHA.cpp
DEP_CPP_CSHA_=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	"..\..\shared\disk\CSHA.h"\
	
NODEP_CPP_CSHA_=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\UCommonStrings.cpp
DEP_CPP_UCOMM=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CArray.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CString.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	"..\..\..\libs2\pgpsdk\pub\include\pgperrors.h"\
	"..\..\..\libs2\pgpsdk\pub\include\pgppubtypes.h"\
	"..\..\..\libs2\pgpsdk\win32\pub\include\pgpconfig.h"\
	"..\..\shared\disk\UCommonStrings.h"\
	"..\..\shared\pgpClientErrors.h"\
	
NODEP_CPP_UCOMM=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	"..\..\shared\disk\CMessageBox.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\UConstantNames.cpp
DEP_CPP_UCONST=\
	"..\..\..\..\..\inc\devioctl.h"\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	"..\..\..\libs2\pgpsdk\pub\include\pgppubtypes.h"\
	"..\..\..\libs2\pgpsdk\win32\pub\include\pgpconfig.h"\
	"..\..\shared\disk\DriverAPI.h"\
	"..\..\shared\disk\pgpdiskbase.h"\
	"..\..\shared\disk\pgpdiskpubtypes.h"\
	"..\..\shared\disk\UConstantNames.h"\
	
NODEP_CPP_UCONST=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\UCryptoFactory.cpp
DEP_CPP_UCRYP=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CArray.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CString.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	"..\..\..\libs2\pgpsdk\pub\include\pgperrors.h"\
	"..\..\..\libs2\pgpsdk\pub\include\pgppubtypes.h"\
	"..\..\..\libs2\pgpsdk\win32\pub\include\pgpconfig.h"\
	"..\..\shared\disk\Crypto.h"\
	"..\..\shared\disk\NativeCryptoModule\UNativeCryptoModule.h"\
	"..\..\shared\disk\pgpdiskbase.h"\
	"..\..\shared\disk\pgpdiskpubtypes.h"\
	"..\..\shared\disk\UCryptoFactory.h"\
	"..\..\shared\pgpClientErrors.h"\
	
NODEP_CPP_UCRYP=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\shared\disk\UFileSys.cpp
DEP_CPP_UFILE=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\UMath.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	"..\..\shared\disk\FileSys.h"\
	"..\..\shared\disk\UFileSys.h"\
	
NODEP_CPP_UFILE=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# End Group
# Begin Group "PFL"

# PROP Default_Filter ""
# Begin Group "classes"

# PROP Default_Filter ""
# Begin Group "drvNT"

# PROP Default_Filter ""
# Begin Group "h No. 6"

# PROP Default_Filter "h"
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\drvNT\CDevice.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\drvNT\CEvent.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\drvNT\CFileImpDrvNT.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\drvNT\CIrp.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\drvNT\CMutexImpDrvNT.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\drvNT\CPFLImpFactoryDrvNT.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\drvNT\CSecurityToken.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\drvNT\CSemaphoreImpDrvNT.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\drvNT\CSpinLockImpDrvNT.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\drvNT\CThreadImpDrvNT.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\drvNT\CTimerImpDrvNT.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\drvNT\CUnicodeString.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\drvNT\FsctlCodes.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h
# End Source File
# End Group
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\drvNT\CDevice.cpp
DEP_CPP_CDEVIC=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CArray.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\UDebug.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CDevice.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CEvent.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CIrp.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CUnicodeString.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	
NODEP_CPP_CDEVIC=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\drvNT\CFileImpDrvNT.cpp
DEP_CPP_CFILE=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CArray.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CFile.h"\
	"..\..\..\libs2\pfl\common\classes\CFileImp.h"\
	"..\..\..\libs2\pfl\common\classes\CImp.h"\
	"..\..\..\libs2\pfl\common\classes\CImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CPFLImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CString.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\classes\UDebug.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CFileImpDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CUnicodeString.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	
NODEP_CPP_CFILE=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\drvNT\CPFLImpFactoryDrvNT.cpp
DEP_CPP_CPFLI=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CArray.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CFile.h"\
	"..\..\..\libs2\pfl\common\classes\CFileImp.h"\
	"..\..\..\libs2\pfl\common\classes\CImp.h"\
	"..\..\..\libs2\pfl\common\classes\CImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CList.h"\
	"..\..\..\libs2\pfl\common\classes\CLookasideList.h"\
	"..\..\..\libs2\pfl\common\classes\CMutex.h"\
	"..\..\..\libs2\pfl\common\classes\CMutexImp.h"\
	"..\..\..\libs2\pfl\common\classes\CPFLImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CQueue.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CSemaphore.h"\
	"..\..\..\libs2\pfl\common\classes\CSemaphoreImp.h"\
	"..\..\..\libs2\pfl\common\classes\CSpinLock.h"\
	"..\..\..\libs2\pfl\common\classes\CSpinLockImp.h"\
	"..\..\..\libs2\pfl\common\classes\CString.h"\
	"..\..\..\libs2\pfl\common\classes\CThread.h"\
	"..\..\..\libs2\pfl\common\classes\CThreadImp.h"\
	"..\..\..\libs2\pfl\common\classes\CTimer.h"\
	"..\..\..\libs2\pfl\common\classes\CTimerImp.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CFileImpDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CMutexImpDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CPFLImpFactoryDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CSemaphoreImpDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CSpinLockImpDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CThreadImpDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CTimerImpDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	
NODEP_CPP_CPFLI=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\drvNT\CSecurityToken.cpp
DEP_CPP_CSECU=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CSecurityToken.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	
NODEP_CPP_CSECU=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\drvNT\CThreadImpDrvNT.cpp
DEP_CPP_CTHRE=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CArray.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CImp.h"\
	"..\..\..\libs2\pfl\common\classes\CImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CList.h"\
	"..\..\..\libs2\pfl\common\classes\CLookasideList.h"\
	"..\..\..\libs2\pfl\common\classes\CPFLImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CQueue.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CSemaphore.h"\
	"..\..\..\libs2\pfl\common\classes\CSpinLock.h"\
	"..\..\..\libs2\pfl\common\classes\CThread.h"\
	"..\..\..\libs2\pfl\common\classes\CThreadImp.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CThreadImpDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	
NODEP_CPP_CTHRE=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\drvNT\CTimerImpDrvNT.cpp
DEP_CPP_CTIME=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CImp.h"\
	"..\..\..\libs2\pfl\common\classes\CImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CPFLImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CTimer.h"\
	"..\..\..\libs2\pfl\common\classes\CTimerImp.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CTimerImpDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	
NODEP_CPP_CTIME=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\drvNT\CUnicodeString.cpp
DEP_CPP_CUNIC=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CArray.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CString.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\CUnicodeString.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	
NODEP_CPP_CUNIC=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\drvNT\NewAndDeleteDrvNT.cpp
DEP_CPP_NEWAN=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpMemoryMgr.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	
NODEP_CPP_NEWAN=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\drvNT\UDebugDrvNT.cpp
DEP_CPP_UDEBU=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\UDebug.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	
NODEP_CPP_UDEBU=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\drvNT\UStaticCppDrvNT.cpp
DEP_CPP_USTAT=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\UStaticCpp.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	
NODEP_CPP_USTAT=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\win32\classes\drvNT\UTimeDrvNT.cpp
DEP_CPP_UTIME=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	
NODEP_CPP_UTIME=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# End Group
# Begin Group "h No. 5"

# PROP Default_Filter "h"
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

SOURCE=..\..\..\libs2\pfl\common\classes\CFile.h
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

SOURCE=..\..\..\libs2\pfl\common\classes\CMutex.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CMutexImp.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CPFLImpFactory.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CQueue.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CRMWOLock.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CRuntime.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CSecureObject.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CSecureString.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CSemaphore.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CSemaphoreImp.h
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

SOURCE=..\..\..\libs2\pfl\common\classes\CString.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CSubsystem.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CSubsystems.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CThread.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CThreadImp.h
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

SOURCE=..\..\..\libs2\pfl\common\classes\UString.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\UTime.h
# End Source File
# End Group
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CFile.cpp
DEP_CPP_CFILE_=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CArray.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CFile.h"\
	"..\..\..\libs2\pfl\common\classes\CFileImp.h"\
	"..\..\..\libs2\pfl\common\classes\CImp.h"\
	"..\..\..\libs2\pfl\common\classes\CImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CPFLImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CString.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	
NODEP_CPP_CFILE_=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CFileImp.cpp
DEP_CPP_CFILEI=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CArray.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CFile.h"\
	"..\..\..\libs2\pfl\common\classes\CFileImp.h"\
	"..\..\..\libs2\pfl\common\classes\CImp.h"\
	"..\..\..\libs2\pfl\common\classes\CImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CPFLImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CString.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	
NODEP_CPP_CFILEI=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CMutex.cpp
DEP_CPP_CMUTE=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CImp.h"\
	"..\..\..\libs2\pfl\common\classes\CImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CMutex.h"\
	"..\..\..\libs2\pfl\common\classes\CMutexImp.h"\
	"..\..\..\libs2\pfl\common\classes\CPFLImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	
NODEP_CPP_CMUTE=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CPFLImpFactory.cpp
DEP_CPP_CPFLIM=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CPFLImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	
NODEP_CPP_CPFLIM=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CRMWOLock.cpp
DEP_CPP_CRMWO=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CMutex.h"\
	"..\..\..\libs2\pfl\common\classes\CPFLImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CRMWOLock.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CSemaphore.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	
NODEP_CPP_CRMWO=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CRuntime.cpp
DEP_CPP_CRUNT=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\UDebug.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	
NODEP_CPP_CRUNT=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CSecureString.cpp
DEP_CPP_CSECUR=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CArray.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CList.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CSecureString.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	
NODEP_CPP_CSECUR=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CSemaphore.cpp
DEP_CPP_CSEMA=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CImp.h"\
	"..\..\..\libs2\pfl\common\classes\CImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CPFLImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CSemaphore.h"\
	"..\..\..\libs2\pfl\common\classes\CSemaphoreImp.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	
NODEP_CPP_CSEMA=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CSpinLock.cpp
DEP_CPP_CSPIN=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CImp.h"\
	"..\..\..\libs2\pfl\common\classes\CImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CPFLImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CSpinLock.h"\
	"..\..\..\libs2\pfl\common\classes\CSpinLockImp.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	
NODEP_CPP_CSPIN=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CString.cpp
DEP_CPP_CSTRI=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CArray.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CString.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	
NODEP_CPP_CSTRI=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CSubsystems.cpp
DEP_CPP_CSUBS=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CSubsystems.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	
NODEP_CPP_CSUBS=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CThread.cpp
DEP_CPP_CTHREA=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CArray.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CImp.h"\
	"..\..\..\libs2\pfl\common\classes\CImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CList.h"\
	"..\..\..\libs2\pfl\common\classes\CLookasideList.h"\
	"..\..\..\libs2\pfl\common\classes\CPFLImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CQueue.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CSemaphore.h"\
	"..\..\..\libs2\pfl\common\classes\CSpinLock.h"\
	"..\..\..\libs2\pfl\common\classes\CThread.h"\
	"..\..\..\libs2\pfl\common\classes\CThreadImp.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	
NODEP_CPP_CTHREA=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CThreadImp.cpp
DEP_CPP_CTHREAD=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CArray.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CImp.h"\
	"..\..\..\libs2\pfl\common\classes\CImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CList.h"\
	"..\..\..\libs2\pfl\common\classes\CLookasideList.h"\
	"..\..\..\libs2\pfl\common\classes\CPFLImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CQueue.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CSemaphore.h"\
	"..\..\..\libs2\pfl\common\classes\CSpinLock.h"\
	"..\..\..\libs2\pfl\common\classes\CThread.h"\
	"..\..\..\libs2\pfl\common\classes\CThreadImp.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	
NODEP_CPP_CTHREAD=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\CTimer.cpp
DEP_CPP_CTIMER=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CErrorState.h"\
	"..\..\..\libs2\pfl\common\classes\CImp.h"\
	"..\..\..\libs2\pfl\common\classes\CImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CPFLImpFactory.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\CTimer.h"\
	"..\..\..\libs2\pfl\common\classes\CTimerImp.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\SingletonMacros.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	
NODEP_CPP_CTIMER=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\classes\UString.cpp
DEP_CPP_USTRI=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\classes\CComboError.h"\
	"..\..\..\libs2\pfl\common\classes\CRuntime.h"\
	"..\..\..\libs2\pfl\common\classes\NewAndDelete.h"\
	"..\..\..\libs2\pfl\common\classes\PFLConstants.h"\
	"..\..\..\libs2\pfl\common\classes\pgpClassesConfig.h"\
	"..\..\..\libs2\pfl\common\classes\UString.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\aep.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\MoreVxdWraps.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\pgpClassesConfigDrv98.h"\
	"..\..\..\libs2\pfl\win32\classes\drv98\sgd.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\pgpClassesConfigDrvNT.h"\
	"..\..\..\libs2\pfl\win32\classes\pgpClassesConfigWin32.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	
NODEP_CPP_USTRI=\
	"..\..\..\libs2\pfl\common\classes\MacErrors.h"\
	"..\..\..\libs2\pfl\win32\classes\drvNT\ntddk.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# End Group
# Begin Group "h No. 4"

# PROP Default_Filter "h"
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpDebug.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpLeaks.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpMem.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpPFLErrors.h
# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpTypes.h
# End Source File
# End Group
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpDebug.c
DEP_CPP_PGPDE=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpStrings.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpLeaks.c
DEP_CPP_PGPLE=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	
NODEP_CPP_PGPLE=\
	"..\..\..\libs2\pfl\common\MacEvents.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpMem.c
DEP_CPP_PGPME=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# Begin Source File

SOURCE=..\..\..\libs2\pfl\common\pgpPFLErrors.c
DEP_CPP_PGPPF=\
	"..\..\..\build\pgpBuild.h"\
	"..\..\..\libs2\pfl\common\pgpBase.h"\
	"..\..\..\libs2\pfl\common\pgpDebug.h"\
	"..\..\..\libs2\pfl\common\pgpLeaks.h"\
	"..\..\..\libs2\pfl\common\pgpMem.h"\
	"..\..\..\libs2\pfl\common\pgpPFLErrors.h"\
	"..\..\..\libs2\pfl\common\pgpPFLPriv.h"\
	"..\..\..\libs2\pfl\common\pgpTypes.h"\
	"..\..\..\libs2\pfl\win32\pgpPFLConfig.h"\
	

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

!ENDIF 

# End Source File
# End Group
# Begin Group "Resource Files"

# PROP Default_Filter ""
# Begin Source File

SOURCE=.\PGPdiskMessages.mc

!IF  "$(CFG)" == "PGPdiskDriverNT - Win32 Release"

# Begin Custom Build - Make message log resource
ProjDir=.
InputPath=.\PGPdiskMessages.mc
InputName=PGPdiskMessages

BuildCmds= \
	mc "$(InputPath)"

"$(ProjDir)\$(InputName).h" : $(SOURCE) "$(INTDIR)" "$(OUTDIR)"
   $(BuildCmds)

"$(ProjDir)\$(InputName).rc" : $(SOURCE) "$(INTDIR)" "$(OUTDIR)"
   $(BuildCmds)
# End Custom Build

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 Debug"

# Begin Custom Build - Add version
ProjDir=.
InputPath=.\PGPdiskMessages.mc
InputName=PGPdiskMessages

BuildCmds= \
	mc "$(InputPath)"

"$(ProjDir)\$(InputName).h" : $(SOURCE) "$(INTDIR)" "$(OUTDIR)"
   $(BuildCmds)

"$(ProjDir)\$(InputName).rc" : $(SOURCE) "$(INTDIR)" "$(OUTDIR)"
   $(BuildCmds)
# End Custom Build

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 DebugWin2k"

# Begin Custom Build - Make message log resource
ProjDir=.
InputPath=.\PGPdiskMessages.mc
InputName=PGPdiskMessages

BuildCmds= \
	mc "$(InputPath)"

"$(ProjDir)\$(InputName).h" : $(SOURCE) "$(INTDIR)" "$(OUTDIR)"
   $(BuildCmds)

"$(ProjDir)\$(InputName).rc" : $(SOURCE) "$(INTDIR)" "$(OUTDIR)"
   $(BuildCmds)
# End Custom Build

!ELSEIF  "$(CFG)" == "PGPdiskDriverNT - Win32 ReleaseWin2k"

# Begin Custom Build - Make message log resource
ProjDir=.
InputPath=.\PGPdiskMessages.mc
InputName=PGPdiskMessages

BuildCmds= \
	mc "$(InputPath)"

"$(ProjDir)\$(InputName).h" : $(SOURCE) "$(INTDIR)" "$(OUTDIR)"
   $(BuildCmds)

"$(ProjDir)\$(InputName).rc" : $(SOURCE) "$(INTDIR)" "$(OUTDIR)"
   $(BuildCmds)
# End Custom Build

!ENDIF 

# End Source File
# End Group
# Begin Source File

SOURCE=.\PGPdiskDriverNT.rc
# End Source File
# End Target
# End Project
