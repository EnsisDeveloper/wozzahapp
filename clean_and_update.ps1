# Script PowerShell COMPLETO para limpar e atualizar tudo
Write-Host "=== LIMPEZA COMPLETA E ATUALIZAÇÃO ===" -ForegroundColor Magenta
Write-Host ""

# 1. LIMPEZA COMPLETA
Write-Host "=== LIMPANDO TUDO ===" -ForegroundColor Red
Write-Host ""

# Limpar cache do Flutter
Write-Host "Limpando cache do Flutter..." -ForegroundColor Yellow
if (Test-Path ".dart_tool") { Remove-Item -Path ".dart_tool" -Recurse -Force }
if (Test-Path "build") { Remove-Item -Path "build" -Recurse -Force }
if (Test-Path ".flutter-plugins") { Remove-Item -Path ".flutter-plugins" -Force }
if (Test-Path ".flutter-plugins-dependencies") { Remove-Item -Path ".flutter-plugins-dependencies" -Force }

# Limpar cache do Android
Write-Host "Limpando cache do Android..." -ForegroundColor Yellow
$androidCachePaths = @(
    "android\app\build",
    "android\.gradle",
    "android\build",
    "android\app\src\main\res\mipmap-*\ic_launcher.png",
    "android\app\src\main\res\drawable*\ic_launcher.png",
    "android\app\src\main\res\drawable*\notification_icon.png"
)

foreach ($cachePath in $androidCachePaths) {
    if (Test-Path $cachePath) {
        Write-Host "Removendo: $cachePath" -ForegroundColor Yellow
        Remove-Item -Path $cachePath -Recurse -Force -ErrorAction SilentlyContinue
    }
}

# 2. ATUALIZAR ÍCONES
Write-Host ""
Write-Host "=== ATUALIZANDO ÍCONES ===" -ForegroundColor Green
Write-Host ""

# Verificar se o logo existe
$logoPath = "assets\image\logo.png"
if (-not (Test-Path $logoPath)) {
    Write-Host "ERRO: Logo nao encontrado em $logoPath" -ForegroundColor Red
    Read-Host "Pressione Enter para sair"
    exit 1
}

Write-Host "Logo encontrado: $logoPath" -ForegroundColor Green

# Diretórios para atualizar
$allResolutions = @(
    "mipmap-hdpi",
    "mipmap-mdpi", 
    "mipmap-xhdpi",
    "mipmap-xxhdpi",
    "mipmap-xxxhdpi",
    "drawable",
    "drawable-v21",
    "drawable-v24"
)

# Criar diretórios e copiar ícones
foreach ($res in $allResolutions) {
    $dirPath = "android\app\src\main\res\$res"
    if (-not (Test-Path $dirPath)) {
        New-Item -ItemType Directory -Path $dirPath -Force
        Write-Host "Diretorio criado: $dirPath" -ForegroundColor Yellow
    }
    
    # Copiar como ic_launcher
    $targetPath = "$dirPath\ic_launcher.png"
    Copy-Item $logoPath $targetPath -Force
    Write-Host "Icone atualizado: $targetPath" -ForegroundColor Green
    
    # Copiar como notification_icon se for drawable
    if ($res -like "drawable*") {
        $notificationPath = "$dirPath\notification_icon.png"
        Copy-Item $logoPath $notificationPath -Force
        Write-Host "Icone de notificacao atualizado: $notificationPath" -ForegroundColor Green
    }
}

# 3. EXECUTAR COMANDOS FLUTTER
Write-Host ""
Write-Host "=== EXECUTANDO COMANDOS FLUTTER ===" -ForegroundColor Cyan
Write-Host ""

Write-Host "Executando: flutter clean" -ForegroundColor Yellow
flutter clean

Write-Host "Executando: flutter pub get" -ForegroundColor Yellow
flutter pub get

Write-Host ""
Write-Host "=== ATUALIZAÇÃO COMPLETA FINALIZADA! ===" -ForegroundColor Magenta
Write-Host ""
Write-Host "✅ Cache limpo completamente" -ForegroundColor Green
Write-Host "✅ Todos os icones atualizados" -ForegroundColor Green
Write-Host "✅ Flutter limpo e atualizado" -ForegroundColor Green
Write-Host ""
Write-Host "AGORA EXECUTE:" -ForegroundColor Yellow
Write-Host "flutter run" -ForegroundColor Cyan
Write-Host ""
Write-Host "IMPORTANTE:" -ForegroundColor Red
Write-Host "1. Desinstale o app do dispositivo" -ForegroundColor Red
Write-Host "2. Reinstale o app" -ForegroundColor Red
Write-Host "3. Os icones devem aparecer corretos em TODOS os lugares" -ForegroundColor Green
Write-Host ""
Read-Host "Pressione Enter para sair"
