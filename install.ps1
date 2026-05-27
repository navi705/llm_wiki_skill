# wiki-skill installer
# Usage: .\install.ps1 -WikiPath "C:\path\to\your\wiki"

param(
    [string]$WikiPath
)

if (-not $WikiPath) {
    $WikiPath = Read-Host "Enter path to your wiki folder (will be created if missing)"
}

$WikiPath = $WikiPath.TrimEnd('\')

# Create wiki folder structure
$folders = @("projects", "knowledge", "self", "_index", "inbox")
foreach ($f in $folders) {
    New-Item -ItemType Directory -Force "$WikiPath\$f" | Out-Null
}
Write-Host "Wiki folders created at: $WikiPath"

# Copy CLAUDE.md template to wiki root
$templateClaude = "$PSScriptRoot\template\CLAUDE.md"
$targetClaude = "$WikiPath\CLAUDE.md"
if (-not (Test-Path $targetClaude)) {
    Copy-Item $templateClaude $targetClaude
    Write-Host "CLAUDE.md created in wiki root"
} else {
    Write-Host "CLAUDE.md already exists — skipped"
}

# Copy skill and patch WIKI_PATH
$commandsDir = "$env:USERPROFILE\.claude\commands"
New-Item -ItemType Directory -Force $commandsDir | Out-Null

$skillContent = Get-Content "$PSScriptRoot\commands\wiki.md" -Raw
$skillContent = $skillContent -replace "REPLACE_WITH_YOUR_WIKI_PATH", $WikiPath
Set-Content "$commandsDir\wiki.md" $skillContent -Encoding UTF8
Write-Host "Skill installed to: $commandsDir\wiki.md"

Write-Host ""
Write-Host "Done. Restart Claude Code, then use /wiki start to verify."
