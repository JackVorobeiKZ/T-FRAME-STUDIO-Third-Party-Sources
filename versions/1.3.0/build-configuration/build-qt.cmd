@echo off
rem Build qtbase + qtsvg 6.12.0 from the published source archives (x64, shared, release).
call "C:\Program Files (x86)\Microsoft Visual Studio\18\BuildTools\VC\Auxiliary\Build\vcvars64.bat" || exit /b 1
set PATH=D:\_tfbuild\venv\Scripts;%PATH%
mkdir D:\_tfbuild\b\base D:\_tfbuild\b\svg 2>nul
cd /d D:\_tfbuild\b\base
call D:\_tfbuild\src\qtbase-6.12.0\configure.bat -release -shared -opensource -confirm-license -nomake tests -nomake examples -prefix D:\_tfbuild\qt || exit /b 2
cmake --build . --parallel 4 || exit /b 3
cmake --install . || exit /b 4
cd /d D:\_tfbuild\b\svg
call D:\_tfbuild\qt\bin\qt-configure-module.bat D:\_tfbuild\src\qtsvg-6.12.0 || exit /b 5
cmake --build . --parallel 4 || exit /b 6
cmake --install . || exit /b 7
echo QT BUILD OK
