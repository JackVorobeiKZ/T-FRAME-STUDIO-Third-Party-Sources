# Sources / Исходники

Download / Скачать: folder `sources/` (also under the tag `v1.2.2-store`).

| Archive | Official origin | Covers |
|---|---|---|
| qtbase-everywhere-src-6.12.0.tar.xz | https://download.qt.io/official_releases/qt/6.12/6.12.0/submodules/ | Qt6Core, Qt6Gui, Qt6Widgets, platform/style/image plugins |
| qtsvg-everywhere-src-6.12.0.tar.xz | https://download.qt.io/official_releases/qt/6.12/6.12.0/submodules/ | Qt6Svg, qsvg, qsvgicon |
| pyside-setup-everywhere-src-6.12.0.tar.xz | https://download.qt.io/official_releases/QtForPython/pyside6/PySide6-6.12.0-src/ | PySide6 and Shiboken6 6.12.0 |

Checksums: `sources/SHA256SUMS.txt`. The archives are unmodified; the application ships **no patches** to these libraries.

## Scope of this set / Что здесь есть и чего нет
EN: The DLL and PYD files come unmodified from the official PySide6-Essentials 6.12.0 and
shiboken6 6.12.0 wheels on PyPI, built by The Qt Company. These are the release sources for those
versions. The Qt Company's exact build configuration for the wheels is not reproduced here, so no
claim of byte-identical rebuilding is made. Our own configuration below builds Qt libraries that
export every symbol the shipped PySide6 modules import.

RU: DLL и PYD взяты без изменений из официальных пакетов PyPI, собранных The Qt Company. Здесь
релизные исходники этих версий. Точная конфигурация сборки пакетов вендором не приводится, поэтому
побайтовое совпадение пересборки не заявляется. Наша конфигурация даёт библиотеки Qt, содержащие
все функции, которые импортируют поставляемые модули PySide6.
