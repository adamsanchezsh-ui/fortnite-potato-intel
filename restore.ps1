$ErrorActionPreference = 'Stop'
$ini = Join-Path $env:LOCALAPPDATA 'FortniteGame\Saved\Config\WindowsClient\GameUserSettings.ini'
if (-not (Test-Path "$ini.backup")) { Write-Host 'Zaloha nenalezena.'; exit 1 }
Set-ItemProperty $ini -Name IsReadOnly -Value $false
Copy-Item "$ini.backup" $ini -Force
Set-ItemProperty $ini -Name IsReadOnly -Value $false
Write-Host 'Puvodni nastaveni obnoveno.'
