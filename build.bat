@echo off
setlocal

set "CONFIG=%~1"
if "%CONFIG%"=="" set "CONFIG=Debug"
set "BUILDDIR=build"
set "DEV="
if /i "%CONFIG%"=="Release" (set "BUILDDIR=build-release" & set "DEV=OFF")
if /i "%CONFIG%"=="devRelease" (set "BUILDDIR=build-release" & set "DEV=ON")

call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvarsall.bat" x64 >nul 2>&1

if defined DEV if exist "%BUILDDIR%\CMakeCache.txt" (
    findstr /x /c:"PROJECA_DEV:BOOL=%DEV%" "%BUILDDIR%\CMakeCache.txt" >nul
    if errorlevel 1 cmake -B %BUILDDIR% -DPROJECA_DEV=%DEV%
    if errorlevel 1 exit /b 1
)

cmake --build %BUILDDIR%

endlocal
