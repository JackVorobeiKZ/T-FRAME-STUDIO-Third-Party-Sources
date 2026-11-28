# Building the libraries / Сборка библиотек

Tools / Инструменты: Windows 10/11 x64, Visual Studio Build Tools (MSVC x64), Windows SDK, CMake,
Ninja, Python 3. Tested with MSVC 19.52, SDK 10.0.28000, CMake 4.4.5, Ninja 1.13.2.

## Qt (tested / проверено)
Extract qtbase and qtsvg into short ASCII paths, then use `build-configuration/build-qt.cmd`
(adjust the paths at the top). In short:

```bat
call vcvars64.bat
mkdir build-qtbase && cd build-qtbase
<qtbase-src>\configure.bat -release -shared -opensource -confirm-license -nomake tests -nomake examples -prefix <prefix>
cmake --build . --parallel && cmake --install .
mkdir ..\build-qtsvg && cd ..\build-qtsvg
<prefix>\bin\qt-configure-module.bat <qtsvg-src>
cmake --build . --parallel && cmake --install .
```

`patches/qtsvg-demo-modification.patch` is only an example of a user modification (it changes one
log message). It is not part of the shipped application.

## PySide6 / Shiboken6 (not tested by us / нами не проверялось)
Follow the instructions inside the pyside-setup archive (libclang is required):

```bat
python setup.py bdist_wheel --qtpaths=<prefix>\bin\qtpaths.exe --limited-api=yes --module-subset=Core,Gui,Widgets,Svg
```
