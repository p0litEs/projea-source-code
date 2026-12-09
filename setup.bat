@echo off
setlocal

set "CONFIG=%~1"
if "%CONFIG%"=="" set "CONFIG=Debug"
if /i "%CONFIG%"=="Release" (set "BUILDDIR=build-release") else (set "BUILDDIR=build")

if exist .cache rmdir /s /q .cache

if not defined VCINSTALLDIR (
    for /f "usebackq tokens=*" %%i in (`"%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe" -latest -property installationPath 2^>nul`) do (
        if exist "%%i\VC\Auxiliary\Build\vcvarsall.bat" (
            call "%%i\VC\Auxiliary\Build\vcvarsall.bat" x64
        )
    )
)

cmake -S . -B %BUILDDIR% -G Ninja -DCMAKE_BUILD_TYPE=%CONFIG%

if /i "%CONFIG%"=="Debug" (
    if exist %BUILDDIR%\compile_commands.json (
        copy /y %BUILDDIR%\compile_commands.json compile_commands.json >nul
    )
)

endlocal
