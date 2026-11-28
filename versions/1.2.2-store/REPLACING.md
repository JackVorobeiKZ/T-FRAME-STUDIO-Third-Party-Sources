# Replacing the libraries / Замена библиотек

The libraries are separate files under `_internal\PySide6` and `_internal\shiboken6`, including the
Python parts `__init__.py`. Replacements must be x64, release, ABI compatible (same Qt 6.x series
or newer within it) and built for the MSVC runtime.

## MSIX (Microsoft Store package)
Files under `C:\Program Files\WindowsApps` are protected by Windows; do not edit them in place.

1. Copy the installed application folder (or unpack your copy of the package with
   `MakeAppx unpack /p app.msix /d unpacked`).
2. Replace the files in `App\_internal\PySide6`.
3. Option A — run unpackaged: start `App\T-FRAME_STUDIO.exe` from your copy.
4. Option B — repackage: `MakeAppx pack /d unpacked /p modified.msix`, create your own code-signing
   certificate whose Subject equals the Publisher in `AppxManifest.xml`, sign with
   `SignTool sign /fd SHA256 ... modified.msix`, trust that certificate on your own computer
   (administrator rights required), remove the installed package and install yours.

RU: Не редактируйте WindowsApps. Скопируйте папку программы, замените файлы и либо запускайте EXE из
копии без установки, либо переупакуйте, подпишите своим сертификатом (с тем же Subject, что и
Publisher), доверьте ему на своём компьютере (нужны права администратора) и установите.

You may modify these libraries and reverse engineer the application as needed to debug your
modifications, as provided by LGPL version 3.
