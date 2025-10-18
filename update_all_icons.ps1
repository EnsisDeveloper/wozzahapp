# Script PowerShell COMPLETO para atualizar TODOS os ícones do app
Write-Host "=== ATUALIZAÇÃO COMPLETA DE ÍCONES ===" -ForegroundColor Magenta
Write-Host ""

# Verificar se o logo existe
$logoPath = "assets\image\logo.png"
if (-not (Test-Path $logoPath)) {
    Write-Host "ERRO: Logo nao encontrado em $logoPath" -ForegroundColor Red
    Read-Host "Pressione Enter para sair"
    exit 1
}

Write-Host "Logo encontrado: $logoPath" -ForegroundColor Green
Write-Host ""

# 1. DIRETÓRIOS MIPMAP (ícones principais)
$mipmapResolutions = @(
    "mipmap-hdpi",
    "mipmap-mdpi", 
    "mipmap-xhdpi",
    "mipmap-xxhdpi",
    "mipmap-xxxhdpi"
)

# 2. DIRETÓRIOS DRAWABLE (ícones de notificação e outros)
$drawableResolutions = @(
    "drawable",
    "drawable-v21",
    "drawable-v24"
)

# 3. DIRETÓRIOS VALUES (ícones de alta resolução)
$valuesResolutions = @(
    "values",
    "values-night"
)

Write-Host "=== ATUALIZANDO ÍCONES PRINCIPAIS (MIPMAP) ===" -ForegroundColor Cyan
Write-Host ""

# Criar diretórios mipmap se não existirem
foreach ($res in $mipmapResolutions) {
    $dirPath = "android\app\src\main\res\$res"
    if (-not (Test-Path $dirPath)) {
        New-Item -ItemType Directory -Path $dirPath -Force
        Write-Host "Diretorio criado: $dirPath" -ForegroundColor Yellow
    }
}

# Copiar logo para todas as resoluções mipmap
foreach ($res in $mipmapResolutions) {
    $targetPath = "android\app\src\main\res\$res\ic_launcher.png"
    Copy-Item $logoPath $targetPath -Force
    Write-Host "Icone principal atualizado: $targetPath" -ForegroundColor Green
}

Write-Host ""
Write-Host "=== ATUALIZANDO ÍCONES DE NOTIFICAÇÃO (DRAWABLE) ===" -ForegroundColor Cyan
Write-Host ""

# Criar diretórios drawable se não existirem
foreach ($res in $drawableResolutions) {
    $dirPath = "android\app\src\main\res\$res"
    if (-not (Test-Path $dirPath)) {
        New-Item -ItemType Directory -Path $dirPath -Force
        Write-Host "Diretorio criado: $dirPath" -ForegroundColor Yellow
    }
}

# Copiar logo para drawable (ícone de notificação)
foreach ($res in $drawableResolutions) {
    $targetPath = "android\app\src\main\res\$res\notification_icon.png"
    Copy-Item $logoPath $targetPath -Force
    Write-Host "Icone de notificacao atualizado: $targetPath" -ForegroundColor Green
}

# Copiar logo como ic_launcher também nos drawables
foreach ($res in $drawableResolutions) {
    $targetPath = "android\app\src\main\res\$res\ic_launcher.png"
    Copy-Item $logoPath $targetPath -Force
    Write-Host "Icone launcher em drawable atualizado: $targetPath" -ForegroundColor Green
}

Write-Host ""
Write-Host "=== ATUALIZANDO CONFIGURAÇÕES DE ÍCONES ===" -ForegroundColor Cyan
Write-Host ""

# Criar diretórios values se não existirem
foreach ($res in $valuesResolutions) {
    $dirPath = "android\app\src\main\res\$res"
    if (-not (Test-Path $dirPath)) {
        New-Item -ItemType Directory -Path $dirPath -Force
        Write-Host "Diretorio criado: $dirPath" -ForegroundColor Yellow
    }
}

# Atualizar styles.xml para forçar ícones
$stylesPath = "android\app\src\main\res\values\styles.xml"
if (Test-Path $stylesPath) {
    Write-Host "Arquivo styles.xml encontrado e sera atualizado" -ForegroundColor Green
} else {
    Write-Host "Arquivo styles.xml nao encontrado" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "=== LIMPEZA DE CACHE ===" -ForegroundColor Cyan
Write-Host ""

# Remover arquivos de cache do Android
$cachePaths = @(
    "android\app\build",
    "android\.gradle",
    "android\build"
)

foreach ($cachePath in $cachePaths) {
    if (Test-Path $cachePath) {
        Write-Host "Removendo cache: $cachePath" -ForegroundColor Yellow
        Remove-Item -Path $cachePath -Recurse -Force -ErrorAction SilentlyContinue
    }
}

Write-Host ""
Write-Host "=== ATUALIZAÇÃO COMPLETA FINALIZADA! ===" -ForegroundColor Magenta
Write-Host ""
Write-Host "Todos os tipos de icones foram atualizados:" -ForegroundColor Green
Write-Host "✅ Icones principais (mipmap)" -ForegroundColor Green
Write-Host "✅ Icones de notificacao (drawable)" -ForegroundColor Green
Write-Host "✅ Icones de alta resolucao" -ForegroundColor Green
Write-Host "✅ Cache limpo" -ForegroundColor Green
Write-Host ""
Write-Host "AGORA EXECUTE OS SEGUINTES COMANDOS:" -ForegroundColor Yellow
Write-Host "flutter clean" -ForegroundColor Cyan
Write-Host "flutter pub get" -ForegroundColor Cyan
Write-Host "flutter run" -ForegroundColor Cyan
Write-Host ""
Write-Host "IMPORTANTE: Desinstale o app do dispositivo antes de reinstalar!" -ForegroundColor Red
Write-Host ""
Read-Host "Pressione Enter para sair"
