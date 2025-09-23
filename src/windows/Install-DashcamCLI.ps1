param (
  [Parameter(Mandatory = $true)]
  [string]$Version
)

$global:ErrorActionPreference = "Stop"
$global:ProgressPreference = "SilentlyContinue"
Set-StrictMode -Version Latest

$Package = "roman-bcny/dashcam-cli#upd"
Write-Host "Installing Dashcam CLI from $Package..."

cmd /c npm install --location=global $Package

Write-Host "Verifying Dashcam CLI Install..."
& dashcam --help
& dashcam --version
