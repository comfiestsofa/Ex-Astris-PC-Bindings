[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

# Convert script directory to Windows forward slash path
$repoDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$repoDir = $repoDir -replace '\\', '/'

$gamepadTemplatePath = "$repoDir/data/MuMuPlayer/gamepadConfig.template.json"
$keymapTemplatePath = "$repoDir/data/MuMuPlayer/keymapConfig.template.json"

$gamepadTemplate = Get-Content $gamepadTemplatePath -Raw -Encoding UTF8
$keymapTemplate = Get-Content $keymapTemplatePath -Raw -Encoding UTF8

# Load templates and expand variables
$gamepadConfig = $gamepadTemplate.Replace('${repo_dir}', $repoDir)
$keymapConfig = $keymapTemplate.Replace('${repo_dir}', $repoDir)

# Convert slashes
$appData = $env:APPDATA -replace '\\', '/'

# com.gryphline.exastris.gp is Global, com.hypergryph.exastris is China
$exaTypes = @(
	"com.gryphline.exastris.gp"
	"com.hypergryph.exastris"
)

# "YXEXA-12.0" is the enhanced Ex Astris MuMuPlayer (EXA-MuMuPlayer)
$mumuTypes = @(
	"YXEXA-12.0"
	"MuMuPlayerGlobal"
	"MuMuPlayerGlobal-12.0"
	"MuMuPlayer"
	"MuMuPlayer-12.0"
)

$utf8NoBom = New-Object System.Text.UTF8Encoding($false)

foreach ($exaType in $exaTypes) {
	foreach ($mumuType in $mumuTypes) {
		Write-Host "Writing configuration for $exaType to MuMuPlayer: $mumuType"

		$gamepadDir = "$appData/Netease/$mumuType/data/gamepadConfig"
		$keymapDir = "$appData/Netease/$mumuType/data/keymapConfig"

		New-Item -ItemType Directory -Force -Path $gamepadDir | Out-Null
		New-Item -ItemType Directory -Force -Path $keymapDir | Out-Null

		$gamepadPath = "$gamepadDir/$exaType.json"
		$keymapPath = "$keymapDir/$exaType.json"

		[System.IO.File]::WriteAllText(
			$gamepadPath,
			$gamepadConfig,
			$utf8NoBom
		)

		[System.IO.File]::WriteAllText(
			$keymapPath,
			$keymapConfig,
			$utf8NoBom
		)

		# Write-Host "Removing unused profiles..."
		# Remove-Item -Path "$keymapDir/$exaType-*.json" -Force -Verbose -ErrorAction SilentlyContinue
	}
}

pause
exit 0
