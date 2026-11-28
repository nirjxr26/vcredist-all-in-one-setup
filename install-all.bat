@echo off
title All-in-One PC Game Redistributables Installer
setlocal enabledelayedexpansion

:: ------------------------------------------------------------
:: 1. Check / Request Administrator Privileges (with fallback)
:: ------------------------------------------------------------
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Requesting Administrator privileges...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs" >nul 2>&1
    if !errorlevel! neq 0 (
        echo.
        echo [ERROR] Could not elevate to Administrator automatically.
        echo Please right-click "install-all.bat" and choose "Run as administrator".
        echo.
        pause
        exit /b 5
    )
    exit /b 0
)

cd /d "%~dp0"
set "LOG=%TEMP%\vcredist-install-log.txt"
echo All-in-One PC Game Redistributables Install Log - %DATE% %TIME% > "%LOG%"

set /a OK_COUNT=0
set /a WARN_COUNT=0
set /a SKIP_COUNT=0
set "REBOOT_NEEDED=0"

cls
echo ============================================================================
echo   All-in-One PC Game Redistributables Installer
echo   Log file: %LOG%
echo ============================================================================
echo.

:: Quick internet check for DirectX Web Setup and .NET 3.5
set "ONLINE=0"
ping -n 1 -w 2000 8.8.8.8 >nul 2>&1 && set "ONLINE=1"
if "%ONLINE%"=="0" (
    ping -n 1 -w 2000 1.1.1.1 >nul 2>&1 && set "ONLINE=1"
)
if "%ONLINE%"=="0" (
    echo [NOTICE] No active internet connection detected.
    echo          DirectX Web Setup and .NET 3.5 require internet access and may fail.
    echo          All offline Visual C++, OpenAL, XNA, and .NET 8.0 setups will still run.
    echo.
)

:: ------------------------------------------------------------
:: 2. Run Installers Sequentially
:: ------------------------------------------------------------
call :RunStep "[1/16]  DirectX End-User Runtime (June 2010)" "dxwebsetup_DirectX_June2010.exe" "/Q"
call :RunStep "[2/16]  OpenAL" "oalinst.exe" "/s"
call :RunStep "[3/16]  Visual C++ 2005 SP1 (x86)" "vcredist_2005_x86.exe" "/q"
call :RunStep "[4/16]  Visual C++ 2005 SP1 (x64)" "vcredist_2005_x64.exe" "/q"
call :RunStep "[5/16]  Visual C++ 2008 SP1 (x86)" "vcredist_2008_x86.exe" "/q"
call :RunStep "[6/16]  Visual C++ 2008 SP1 (x64)" "vcredist_2008_x64.exe" "/q"
call :RunStep "[7/16]  Visual C++ 2010 SP1 (x86)" "vcredist_2010_x86.exe" "/q /norestart"
call :RunStep "[8/16]  Visual C++ 2010 SP1 (x64)" "vcredist_2010_x64.exe" "/q /norestart"
call :RunStep "[9/16]  Visual C++ 2012 Update 4 (x86)" "vcredist_2012_x86.exe" "/install /quiet /norestart"
call :RunStep "[10/16] Visual C++ 2012 Update 4 (x64)" "vcredist_2012_x64.exe" "/install /quiet /norestart"
call :RunStep "[11/16] Visual C++ 2013 (x86)" "vcredist_2013_x86.exe" "/install /quiet /norestart"
call :RunStep "[12/16] Visual C++ 2013 (x64)" "vcredist_2013_x64.exe" "/install /quiet /norestart"
call :RunStep "[13/16] Visual C++ 2015-2022 (x86)" "vc_redist_2015_2022_x86.exe" "/install /quiet /norestart"
call :RunStep "[14/16] Visual C++ 2015-2022 (x64)" "vc_redist_2015_2022_x64.exe" "/install /quiet /norestart"

if exist "xnafx40_redist.msi" (
    echo [15/16] Microsoft XNA Framework 4.0...
    call :ExecWithRetry "msiexec" "/i ^"xnafx40_redist.msi^" /qn /norestart" "[15/16] Microsoft XNA Framework 4.0"
) else (
    echo [15/16] Microsoft XNA Framework 4.0 - SKIPPED ^(file not found^)
    echo [SKIP] xnafx40_redist.msi not found >> "%LOG%"
    set /a SKIP_COUNT+=1
)

call :RunStep "[16/16] .NET Desktop Runtime 8.0 (x64)" "windowsdesktop-runtime-8.0-win-x64.exe" "/install /quiet /norestart"

:: ------------------------------------------------------------
:: 3. Optional: Enable .NET Framework 3.5 via DISM
:: ------------------------------------------------------------
echo.
echo [Extra] Checking / Enabling .NET Framework 3.5 (for older 2006-2012 games)...
dism /online /enable-feature /featurename:NetFx3 /All /NoRestart >nul 2>&1
set "DISM_RC=!errorlevel!"
if "!DISM_RC!"=="0" (
    echo   -^> OK
    echo [OK] .NET Framework 3.5 enabled >> "%LOG%"
) else if "!DISM_RC!"=="3010" (
    echo   -^> OK ^(reboot recommended^)
    set "REBOOT_NEEDED=1"
    echo [OK] .NET Framework 3.5 enabled ^(3010^) >> "%LOG%"
) else (
    echo   -^> Skipped or needs Windows Update / internet ^(exit !DISM_RC!^)
    echo [INFO] .NET Framework 3.5 DISM returned !DISM_RC! >> "%LOG%"
)

:: ------------------------------------------------------------
:: 4. Final Summary
:: ------------------------------------------------------------
echo.
echo ============================================================================
echo   Installation Summary
echo   --------------------------------------------------------------------------
echo   Succeeded / Already Present : %OK_COUNT%
echo   Skipped (Missing Files)     : %SKIP_COUNT%
echo   Warnings / Failed           : %WARN_COUNT%
if "%REBOOT_NEEDED%"=="1" (
    echo   Reboot Status               : Recommended ^(restart your PC before gaming^)
) else (
    echo   Reboot Status               : Not required
)
echo   Full Log                    : %LOG%
echo ============================================================================
if %WARN_COUNT% gtr 0 (
    echo.
    echo [!] One or more setups returned a warning or error.
    echo     See the "Troubleshooting and Error Codes" section in README.md.
)
echo.
pause
exit /b 0

:: ------------------------------------------------------------
:: Subroutines
:: ------------------------------------------------------------
:RunStep
set "LABEL=%~1"
set "EXE=%~2"
set "ARGS=%~3"
if not exist "%EXE%" (
    echo %LABEL% - SKIPPED ^(%EXE% not found^)
    echo [SKIP] %EXE% not found >> "%LOG%"
    set /a SKIP_COUNT+=1
    exit /b 0
)
echo %LABEL%...
call :ExecWithRetry "%EXE%" "%ARGS%" "%LABEL%"
exit /b 0

:ExecWithRetry
set "TARGET=%~1"
set "TARGET_ARGS=%~2"
set "STEP_NAME=%~3"

start "" /wait "%TARGET%" %TARGET_ARGS%
set "RC=!errorlevel!"

:: If Windows Installer is busy (1618), wait 5s and retry once
if "!RC!"=="1618" (
    echo   -^> Installer busy ^(1618^), waiting 5 seconds and retrying...
    timeout /t 5 /nobreak >nul
    start "" /wait "%TARGET%" %TARGET_ARGS%
    set "RC=!errorlevel!"
)

call :PrintStatus !RC! "%STEP_NAME%"
exit /b 0

:PrintStatus
set "RC=%~1"
set "STEP_NAME=%~2"
if "%RC%"=="0" (
    echo   -^> OK
    echo [OK] %STEP_NAME% ^(0^) >> "%LOG%"
    set /a OK_COUNT+=1
) else if "%RC%"=="3010" (
    echo   -^> OK ^(reboot recommended^)
    echo [OK] %STEP_NAME% ^(3010 - reboot recommended^) >> "%LOG%"
    set /a OK_COUNT+=1
    set "REBOOT_NEEDED=1"
) else if "%RC%"=="1641" (
    echo   -^> OK ^(reboot recommended^)
    echo [OK] %STEP_NAME% ^(1641 - reboot initiated/pending^) >> "%LOG%"
    set /a OK_COUNT+=1
    set "REBOOT_NEEDED=1"
) else if "%RC%"=="1638" (
    echo   -^> OK ^(newer or same version already installed^)
    echo [OK] %STEP_NAME% ^(1638 - already installed^) >> "%LOG%"
    set /a OK_COUNT+=1
) else if "%RC%"=="1618" (
    echo   -^> FAILED ^(1618: Another installation is in progress. Close other setups/Windows Update and retry.^)
    echo [WARN] %STEP_NAME% ^(1618 - busy^) >> "%LOG%"
    set /a WARN_COUNT+=1
) else if "%RC%"=="1603" (
    echo   -^> FAILED ^(1603: Fatal install error. Reboot PC, temporarily pause antivirus, and re-run.^)
    echo [WARN] %STEP_NAME% ^(1603 - fatal error^) >> "%LOG%"
    set /a WARN_COUNT+=1
) else if "%RC%"=="1602" (
    echo   -^> CANCELLED ^(1602: Installation cancelled by user.^)
    echo [WARN] %STEP_NAME% ^(1602 - cancelled^) >> "%LOG%"
    set /a WARN_COUNT+=1
) else if "%RC%"=="1625" (
    echo   -^> BLOCKED ^(1625: Installation blocked by system policy / Administrator restriction.^)
    echo [WARN] %STEP_NAME% ^(1625 - policy blocked^) >> "%LOG%"
    set /a WARN_COUNT+=1
) else if "%RC%"=="5" (
    echo   -^> FAILED ^(5: Access denied. Right-click install-all.bat and Run as administrator.^)
    echo [WARN] %STEP_NAME% ^(5 - access denied^) >> "%LOG%"
    set /a WARN_COUNT+=1
) else (
    echo   -^> WARNING ^(exit code %RC% - check README.md for details^)
    echo [WARN] %STEP_NAME% ^(exit code %RC%^) >> "%LOG%"
    set /a WARN_COUNT+=1
)
exit /b 0
