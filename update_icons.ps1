# Script PowerShell para atualizar ícones do app
Write-Host "Atualizando icones do app..." -ForegroundColor Green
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

# Diretórios de resolução
$resolutions = @(
    "mipmap-hdpi",
    "mipmap-mdpi", 
    "mipmap-xhdpi",
    "mipmap-xxhdpi",
    "mipmap-xxxhdpi"
)

# Criar diretórios se não existirem
foreach ($res in $resolutions) {
    $dirPath = "android\app\src\main\res\$res"
    if (-not (Test-Path $dirPath)) {
        New-Item -ItemType Directory -Path $dirPath -Force
        Write-Host "Diretorio criado: $dirPath" -ForegroundColor Yellow
    }
}

Write-Host "Copiando logo para todas as resolucoes..." -ForegroundColor Cyan
Write-Host ""

# Copiar logo para todas as resoluções
foreach ($res in $resolutions) {
    $targetPath = "android\app\src\main\res\$res\ic_launcher.png"
    Copy-Item $logoPath $targetPath -Force
    Write-Host "Icone atualizado: $targetPath" -ForegroundColor Green
}

Write-Host ""
Write-Host "Icones atualizados com sucesso!" -ForegroundColor Green
Write-Host ""
Write-Host "Agora execute os seguintes comandos:" -ForegroundColor Yellow
Write-Host "flutter clean" -ForegroundColor Cyan
Write-Host "flutter pub get" -ForegroundColor Cyan
Write-Host "flutter run" -ForegroundColor Cyan
Write-Host ""
Read-Host "Pressione Enter para sair"
