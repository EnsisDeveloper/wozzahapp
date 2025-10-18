# Script para restaurar ícones originais do user
Write-Host "=== RESTAURANDO ÍCONES ORIGINAIS ===" -ForegroundColor Magenta
Write-Host ""

# Verificar se playstore.png existe (pode ser o ícone original)
$playstorePath = "android\app\src\main\res\playstore.png"
if (Test-Path $playstorePath) {
    Write-Host "Arquivo playstore.png encontrado!" -ForegroundColor Green
    Write-Host "Este pode ser o ícone original do user." -ForegroundColor Yellow
    Write-Host ""
    
    # Perguntar se quer restaurar deste arquivo
    $restoreChoice = Read-Host "Quer restaurar os icones do playstore.png? (s/n)"
    
    if ($restoreChoice -eq "s" -or $restoreChoice -eq "S") {
        Write-Host "Restaurando icones do playstore.png..." -ForegroundColor Green
        
        # Diretórios para restaurar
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
        
        foreach ($res in $allResolutions) {
            $dirPath = "android\app\src\main\res\$res"
            if (Test-Path $dirPath) {
                # Restaurar ic_launcher
                $targetPath = "$dirPath\ic_launcher.png"
                Copy-Item $playstorePath $targetPath -Force
                Write-Host "Icone restaurado: $targetPath" -ForegroundColor Green
                
                # Restaurar notification_icon se for drawable
                if ($res -like "drawable*") {
                    $notificationPath = "$dirPath\notification_icon.png"
                    Copy-Item $playstorePath $notificationPath -Force
                    Write-Host "Icone de notificacao restaurado: $notificationPath" -ForegroundColor Green
                }
            }
        }
        
        Write-Host ""
        Write-Host "✅ Icones restaurados com sucesso!" -ForegroundColor Green
        Write-Host "Agora execute: flutter clean && flutter pub get" -ForegroundColor Yellow
        
    } else {
        Write-Host "Restauracao cancelada." -ForegroundColor Yellow
    }
    
} else {
    Write-Host "❌ Arquivo playstore.png nao encontrado!" -ForegroundColor Red
    Write-Host ""
    Write-Host "OPCOES DE RESTAURACAO:" -ForegroundColor Cyan
    Write-Host "1. Verificar se existe backup automatico do Windows" -ForegroundColor Yellow
    Write-Host "2. Restaurar de um backup anterior" -ForegroundColor Yellow
    Write-Host "3. Usar icones de outro projeto similar" -ForegroundColor Yellow
    Write-Host ""
}

Write-Host ""
Write-Host "=== VERIFICANDO BACKUP AUTOMATICO ===" -ForegroundColor Cyan
Write-Host ""

# Verificar se existe backup automático do Windows
$backupPaths = @(
    "android\app\src\main\res\mipmap-hdpi\ic_launcher.png.bak",
    "android\app\src\main\res\mipmap-hdpi\ic_launcher.png.old",
    "android\app\src\main\res\mipmap-hdpi\ic_launcher.png.original"
)

$foundBackup = $false
foreach ($backupPath in $backupPaths) {
    if (Test-Path $backupPath) {
        Write-Host "✅ Backup encontrado: $backupPath" -ForegroundColor Green
        $foundBackup = $true
    }
}

if (-not $foundBackup) {
    Write-Host "❌ Nenhum backup automatico encontrado" -ForegroundColor Red
    Write-Host ""
    Write-Host "SUGESTAO:" -ForegroundColor Yellow
    Write-Host "O Windows pode ter criado um backup automatico." -ForegroundColor Yellow
    Write-Host "Verifique na pasta do projeto se existe:" -ForegroundColor Yellow
    Write-Host "- ic_launcher.png.bak" -ForegroundColor Yellow
    Write-Host "- ic_launcher.png.old" -ForegroundColor Yellow
    Write-Host "- ic_launcher.png.original" -ForegroundColor Yellow
}

Write-Host ""
Read-Host "Pressione Enter para sair"
