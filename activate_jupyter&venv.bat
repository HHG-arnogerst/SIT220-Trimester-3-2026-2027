@echo on

cd /d D:\Project\SIT220

call .venv\Scripts\activate

if errorlevel 1 (
    echo Cannot activate virtual environment!
    pause
    exit /b 1
)

set "PATH=D:\IDE\Pandoc;%PATH%"



where pandoc
pandoc --version



set "PATH=D:\MikTex\miktex\bin\x64;%PATH%"

where xelatex
where miktex


python -m notebook

echo Done!
pause