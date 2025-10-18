@echo off
echo Atualizando icones do app...
echo.

REM Verificar se o logo existe
if not exist "assets\image\logo.png" (
    echo ERRO: Logo nao encontrado em assets\image\logo.png
    pause
    exit /b 1
)

echo Logo encontrado: assets\image\logo.png
echo.

REM Criar diretórios se não existirem
if not exist "android\app\src\main\res\mipmap-hdpi" mkdir "android\app\src\main\res\mipmap-hdpi"
if not exist "android\app\src\main\res\mipmap-mdpi" mkdir "android\app\src\main\res\mipmap-mdpi"
if not exist "android\app\src\main\res\mipmap-xhdpi" mkdir "android\app\src\main\res\mipmap-xhdpi"
if not exist "android\app\src\main\res\mipmap-xxhdpi" mkdir "android\app\src\main\res\mipmap-xxhdpi"
if not exist "android\app\src\main\res\mipmap-xxxhdpi" mkdir "android\app\src\main\res\mipmap-xxxhdpi"

echo Copiando logo para todas as resolucoes...
echo.

REM Copiar logo para todas as resoluções
copy "assets\image\logo.png" "android\app\src\main\res\mipmap-hdpi\ic_launcher.png" /Y
copy "assets\image\logo.png" "android\app\src\main\res\mipmap-mdpi\ic_launcher.png" /Y
copy "assets\image\logo.png" "android\app\src\main\res\mipmap-xhdpi\ic_launcher.png" /Y
copy "assets\image\logo.png" "android\app\src\main\res\mipmap-xxhdpi\ic_launcher.png" /Y
copy "assets\image\logo.png" "android\app\src\main\res\mipmap-xxxhdpi\ic_launcher.png" /Y

echo.
echo Icones atualizados com sucesso!
echo.
echo Agora execute: flutter clean && flutter pub get
echo.
pause
