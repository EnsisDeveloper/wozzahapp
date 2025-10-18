@echo off
echo 🔧 Corrigindo splash screen do app user...
echo.

echo Limpando cache do Flutter...
flutter clean

echo.
echo Obtendo dependências...
flutter pub get

echo.
echo Executando o app user...
flutter run
