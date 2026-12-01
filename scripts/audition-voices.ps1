<#
.SYNOPSIS
  Generate short Edge TTS samples so you can pick a narration voice.
.EXAMPLE
  .\scripts\audition-voices.ps1
  .\scripts\audition-voices.ps1 -Text "Welcome to TaskFlow." -Rate "+5%"
  .\scripts\audition-voices.ps1 -Voices en-US-AndrewNeural,en-US-EmmaNeural
  .\scripts\audition-voices.ps1 -ProjectPath "E:\Projects\app-videos"
#>
param(
    [string]$Text = "Welcome! In the next minute, I'll show you how to set up your first project, invite your team, and start getting work done faster.",
    [string[]]$Voices = @("en-US-GuyNeural", "en-US-JennyNeural", "en-US-AriaNeural", "en-GB-SoniaNeural", "fil-PH-AngeloNeural"),
    [string]$Rate = "+0%",
    [string]$ProjectName = "app-videos",
    [string]$ProjectPath = ""   # full path to the project; default: <repo>\<ProjectName>
)

$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot
$Project = if ($ProjectPath) { [IO.Path]::GetFullPath($ProjectPath) } else { Join-Path $Root $ProjectName }
$OutDir = Join-Path $Project "audition"
New-Item -ItemType Directory -Force $OutDir | Out-Null

# Prefer the edge-tts CLI; fall back to "python -m edge_tts"
$useModule = -not (Get-Command edge-tts -ErrorAction SilentlyContinue)

foreach ($v in $Voices) {
    $file = Join-Path $OutDir "$v.mp3"
    Write-Host "Generating $v ..."
    if ($useModule) {
        python -m edge_tts --voice $v --rate=$Rate --text $Text --write-media $file
    } else {
        edge-tts --voice $v --rate=$Rate --text $Text --write-media $file
    }
}

Write-Host "`nSamples saved to $OutDir" -ForegroundColor Green
Write-Host "Listen, then set 'voice' and 'rate' in $Project\brand.md."
Write-Host "More voices: edge-tts --list-voices"
Invoke-Item $OutDir
