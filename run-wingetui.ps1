# run-wingetui.ps1
# Descarga e instala WingetUI (última versión oficial)
$exeUrl = "https://github.com/marticliment/WingetUI/releases/latest/download/WingetUI.Installer.exe"
$tmpExe = "$env:TEMP\WingetUI.Installer.exe"

Write-Host "[*] Descargando WingetUI..." -ForegroundColor Yellow
Invoke-WebRequest -Uri $exeUrl -OutFile $tmpExe -UseBasicParsing

Write-Host "[*] Desbloqueando archivo..." -ForegroundColor Cyan
Unblock-File -Path $tmpExe

Write-Host "[*] Instalando WingetUI..." -ForegroundColor Green
Start-Process $tmpExe -ArgumentList "/silent" -Wait

Write-Host "[+] WingetUI instalado correctamente." -ForegroundColor Green