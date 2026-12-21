@echo off
setlocal
cd /d "%~dp0"

set "VSWHERE=%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe"
for /f "usebackq delims=" %%i in (`"%VSWHERE%" -latest -products * -property installationPath`) do set "VSDIR=%%i"
if not defined VSDIR set "VSDIR=%ProgramFiles%\Microsoft Visual Studio\18\Community"

call "%VSDIR%\VC\Auxiliary\Build\vcvars64.bat" >nul 2>&1 || exit /b 1

if not exist build mkdir build
cl /nologo /std:c++20 /utf-8 /EHsc /W4 /Zi /Fobuild\ /Fdbuild\ /Febuild\main.exe src\*.cpp /link /PDB:build\main.pdb
