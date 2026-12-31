# Builds the plugin and creates the release zip in dist
param(
    [string]$DotNet = 'dotnet',
    [string]$FluentSearchDir = 'C:\Program Files\Fluent Search'
)
$ErrorActionPreference = 'Stop'
$proj = Join-Path $PSScriptRoot 'Clipboard.Fluent.Plugin\Clipboard.Fluent.Plugin.csproj'
$version = ([version]([xml](Get-Content $proj -Raw)).SelectSingleNode('//Version').InnerText).ToString(3)
$info = Get-Content (Join-Path $PSScriptRoot 'Clipboard.Fluent.Plugin\pluginsInfo.json') -Raw | ConvertFrom-Json
if ($info.Version -ne "$version.0" -or $info.InstalledVersion -ne "$version.0") { throw 'pluginsInfo.json and the csproj have different versions.' }
$dist = Join-Path $PSScriptRoot 'dist'
$stage = Join-Path $dist "Clipboard.Fluent.Plugin-$version"
if (Test-Path $stage) { Remove-Item $stage -Recurse -Force }

# DebugType=none: keeps the folder names of the build machine out of the dll
& $DotNet build $proj -c Release --no-incremental -p:DebugType=none "-p:FluentSearchDir=$FluentSearchDir" -o "$stage\plugin"
if ($LASTEXITCODE) { throw 'Build failed.' }
Copy-Item (Join-Path $PSScriptRoot 'install.ps1'), (Join-Path $PSScriptRoot 'README.md'), (Join-Path $PSScriptRoot 'clipboard_image.jpg') $stage
Compress-Archive $stage "$stage.zip" -Force
Get-FileHash "$stage.zip" -Algorithm SHA256
