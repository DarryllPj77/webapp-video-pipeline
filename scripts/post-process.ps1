<#
.SYNOPSIS
  FFmpeg helpers for rendered videos.
.EXAMPLE
  .\scripts\post-process.ps1 -InputFile app-videos\out\demo.mp4 -Compress
  .\scripts\post-process.ps1 -InputFile app-videos\out\demo.mp4 -Thumbnail 3
  .\scripts\post-process.ps1 -InputFile app-videos\out\demo.mp4 -Vertical
#>
param(
    [Parameter(Mandatory = $true)][string]$InputFile,
    [switch]$Compress,
    [double]$Thumbnail = -1,
    [switch]$Vertical
)

$ErrorActionPreference = "Stop"
if (-not (Get-Command ffmpeg -ErrorAction SilentlyContinue)) { throw "ffmpeg not found. Install with: winget install Gyan.FFmpeg" }
if (-not (Test-Path $InputFile)) { throw "File not found: $InputFile" }

$dir  = Split-Path -Parent (Resolve-Path $InputFile)
$base = [IO.Path]::GetFileNameWithoutExtension($InputFile)
$did  = $false

if ($Compress) {
    $out = Join-Path $dir "$base-web.mp4"
    ffmpeg -y -i $InputFile -c:v libx264 -crf 23 -preset slow -c:a aac -b:a 128k -movflags +faststart $out
    Write-Host "Compressed -> $out" -ForegroundColor Green; $did = $true
}
if ($Thumbnail -ge 0) {
    $out = Join-Path $dir "$base-thumb.png"
    ffmpeg -y -ss $Thumbnail -i $InputFile -frames:v 1 $out
    Write-Host "Thumbnail -> $out" -ForegroundColor Green; $did = $true
}
if ($Vertical) {
    # Center crop to 9:16 then scale to 1080x1920. For a proper re-framed version use prompt 07.
    $out = Join-Path $dir "$base-9x16.mp4"
    ffmpeg -y -i $InputFile -vf "crop=ih*9/16:ih,scale=1080:1920" -c:a copy $out
    Write-Host "Vertical -> $out" -ForegroundColor Green; $did = $true
}
if (-not $did) { Write-Host "Nothing to do. Add -Compress, -Thumbnail <seconds>, or -Vertical." -ForegroundColor Yellow }
