@echo off
title All-in-One PC Game Redistributables Installer
setlocal enabledelayedexpansion

:: Auto-elevate to Administrator
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Requesting Administrator privileges...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

cd /d "%~dp0"

echo ============================================================
echo   All-in-One PC Game Redistributables Installer
echo ============================================================
echo.

call :RunStep "[1/16] DirectX End-User Runtime (June 2010)" "dxwebsetup_DirectX_June2010.exe" "/Q"
call :RunStep "[2/16] OpenAL" "oalinst.exe" "/s"
call :RunStep "[3/16] Visual C++ 2005 SP1 (x86)" "vcredist_2005_x86.exe" "/q"
call :RunStep "[4/16] Visual C++ 2005 SP1 (x64)" "vcredist_2005_x64.exe" "/q"
call :RunStep "[5/16] Visual C++ 2008 SP1 (x86)" "vcredist_2008_x86.exe" "/q"
call :RunStep "[6/16] Visual C++ 2008 SP1 (x64)" "vcredist_2008_x64.exe" "/q"
call :RunStep "[7/16] Visual C++ 2010 SP1 (x86)" "vcredist_2010_x86.exe" "/q /norestart"
call :RunStep "[8/16] Visual C++ 2010 SP1 (x64)" "vcredist_2010_x64.exe" "/q /norestart"
call :RunStep "[9/16] Visual C++ 2012 Update 4 (x86)" "vcredist_2012_x86.exe" "/install /quiet /norestart"
call :RunStep "[10/16] Visual C++ 2012 Update 4 (x64)" "vcredist_2012_x64.exe" "/install /quiet /norestart"
call :RunStep "[11/16] Visual C++ 2013 (x86)" "vcredist_2013_x86.exe" "/install /quiet /norestart"
call :RunStep "[12/16] Visual C++ 2013 (x64)" "vcredist_2013_x64.exe" "/install /quiet /norestart"
call :RunStep "[13/16] Visual C++ 2015-2022 (x86)" "vc_redist_2015_2022_x86.exe" "/install /quiet /norestart"
call :RunStep "[14/16] Visual C++ 2015-2022 (x64)" "vc_redist_2015_2022_x64.exe" "/install /quiet /norestart"

if exist "xnafx40_redist.msi" (
    echo [15/16] Microsoft XNA Framework 4.0...
    start "" /wait msiexec /i "xnafx40_redist.msi" /qn /norestart
    call :PrintStatus !errorlevel!
) else (
    echo [15/16] SKIPPED ^(xnafx40_redist.msi not found^)
)

call :RunStep "[16/16] .NET Desktop Runtime 8.0 (x64)" "windowsdesktop-runtime-8.0-win-x64.exe" "/install /quiet /norestart"

echo.
echo [Optional] Enabling .NET Framework 3.5 (for older 2006-2012 games)...
dism /online /enable-feature /featurename:NetFx3 /All /NoRestart >nul 2>&1
if !errorlevel! equ 0 (
    echo   -> OK
) else (
    echo   -> Skipped or requires Windows Update / reboot ^(exit !errorlevel!^)
)

echo.
echo ============================================================
echo   All redistributables processed! Reboot if prompted.
echo ============================================================
pause
exit /b 0

:RunStep
set "LABEL=%~1"
set "EXE=%~2"
set "ARGS=%~3"
if not exist "%EXE%" (
    echo %LABEL% - SKIPPED ^(%EXE% not found^)
    exit /b 0
)
echo %LABEL%...
start "" /wait "%EXE%" %ARGS%
call :PrintStatus !errorlevel!
exit /b 0

:PrintStatus
set "RC=%~1"
if "%RC%"=="0" (
    echo   -> OK
) else if "%RC%"=="3010" (
    echo   -> OK ^(reboot recommended^)
) else if "%RC%"=="1638" (
    echo   -> OK ^(newer version already installed^)
) else (
    echo   -> Finished with exit code %RC%
)
exit /b 0
