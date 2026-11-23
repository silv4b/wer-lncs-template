@echo off
setlocal
cd /d "%~dp0"

if exist overleaf.zip del overleaf.zip

tar -a -cf overleaf.zip --exclude "*-converted-to.*" ^
    main.tex ^
    authors.tex ^
    sections ^
    references.bib ^
    figures ^
    llncs.cls ^
    splncs04.bst ^
    README.md

if errorlevel 1 (
    echo Falha ao criar overleaf.zip
    exit /b 1
)

echo Criado: %~dp0overleaf.zip
