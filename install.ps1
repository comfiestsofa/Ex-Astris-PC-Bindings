[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

# Convert current directory to Windows forward slash path
$repoDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$repoDir = $repoDir -replace '\\','/'

$gamepadTemplatePath = Join-Path $repoDir "data/MuMuPlayer/gamepadConfig.template.json"
$keymapTemplatePath  = Join-Path $repoDir "data/MuMuPlayer/keymapConfig.template.json"

$gamepadTemplate = Get-Content $gamepadTemplatePath -Raw -Encoding UTF8
$keymapTemplate  = Get-Content $keymapTemplatePath -Raw -Encoding UTF8

$gamepadConfig = $gamepadTemplate.Replace('${repo_dir}', $repoDir)
$keymapConfig  = $keymapTemplate.Replace('${repo_dir}', $repoDir)

$gamepadPathGlobal = Join-Path $env:APPDATA "Netease\MuMuPlayerGlobal\data\gamepadConfig\com.gryphline.exastris.gp.json"
$keymapPathGlobal  = Join-Path $env:APPDATA "Netease\MuMuPlayerGlobal\data\keymapConfig\com.gryphline.exastris.gp.json"
$gamepadPathChina = Join-Path $env:APPDATA "Netease\MuMuPlayerGlobal\data\gamepadConfig\com.gryphline.exastris.json"
$keymapPathChina  = Join-Path $env:APPDATA "Netease\MuMuPlayerGlobal\data\keymapConfig\com.gryphline.exastris.json"

New-Item -ItemType Directory -Force -Path (Split-Path $gamepadPathGlobal) | Out-Null
New-Item -ItemType Directory -Force -Path (Split-Path $keymapPathGlobal) | Out-Null
New-Item -ItemType Directory -Force -Path (Split-Path $gamepadPathChina) | Out-Null
New-Item -ItemType Directory -Force -Path (Split-Path $keymapPathChina) | Out-Null

$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllText($gamepadPathGlobal, $gamepadConfig, $utf8NoBom)
[System.IO.File]::WriteAllText($keymapPathGlobal, $keymapConfig, $utf8NoBom)
[System.IO.File]::WriteAllText($gamepadPathChina, $gamepadConfig, $utf8NoBom)
[System.IO.File]::WriteAllText($keymapPathChina, $keymapConfig, $utf8NoBom)
