$ErrorActionPreference = 'Stop'
$ini = Join-Path $env:LOCALAPPDATA 'FortniteGame\Saved\Config\WindowsClient\GameUserSettings.ini'
if (Get-Process 'FortniteClient*' -ErrorAction SilentlyContinue) { Write-Host 'Nejdriv zavri Fortnite.'; exit 1 }
if (-not (Test-Path $ini)) { Write-Host 'Soubor nenalezen. Spust aspon jednou Fortnite.'; exit 1 }

Set-ItemProperty $ini -Name IsReadOnly -Value $false
if (-not (Test-Path "$ini.backup")) { Copy-Item $ini "$ini.backup" }

$set = [ordered]@{
  'sg.ResolutionQuality' = '75'
  'sg.ViewDistanceQuality' = '1'
  'sg.AntiAliasingQuality' = '0'
  'sg.ShadowQuality' = '0'
  'sg.GlobalIlluminationQuality' = '0'
  'sg.ReflectionQuality' = '0'
  'sg.PostProcessQuality' = '0'
  'sg.TextureQuality' = '0'
  'sg.EffectsQuality' = '0'
  'sg.FoliageQuality' = '0'
  'sg.ShadingQuality' = '0'
  'bShowGrass' = 'False'
  'bMotionBlur' = 'False'
  'bUseVSync' = 'False'
}

$text = [IO.File]::ReadAllText($ini)
foreach ($key in $set.Keys) {
  $pattern = '(?m)^' + [regex]::Escape($key) + '=[^\r\n]*'
  if ($text -match $pattern) { $text = $text -replace $pattern, "$key=$($set[$key])" }
  else { Write-Host "Preskoceno (neni v souboru): $key" }
}
[IO.File]::WriteAllText($ini, $text)
Set-ItemProperty $ini -Name IsReadOnly -Value $true
Write-Host 'Hotovo. Okno muzes zavrit, nastaveni zustane.'
