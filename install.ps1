# Quits Fluent Search, installs the plugin and starts Fluent Search again
$ErrorActionPreference = 'Stop'
$exe = 'C:\Program Files\Fluent Search\FluentSearch.exe'
$src = Join-Path $PSScriptRoot 'plugin' # release zip
if (-not (Test-Path $src)) { $src = Join-Path $PSScriptRoot 'Clipboard.Fluent.Plugin\bin\Release\net11.0' } # built from source
$root = Join-Path $env:APPDATA 'Blast'
$dst = Join-Path $root 'FluentSearchPlugins\Clipboard'
$dll = 'Clipboard.Fluent.Plugin.dll'
if (-not (Test-Path "$src\$dll")) { throw 'Build output not found.' }
if (-not (Test-Path $exe)) { throw "Fluent Search not found: $exe" }

# Previous versions and the settings (these contain the kept items) are moved / copied here
$backup = Join-Path $HOME ('FluentSearch-clipboard-backup\' + (Get-Date -Format 'yyyyMMdd-HHmmss'))
New-Item -ItemType Directory -Force $backup | Out-Null
Copy-Item "$root\Settings\Clipboard*.json" $backup

# Only quit Fluent Search of this user session, not its index service
$session = (Get-Process -Id $PID).SessionId
$running = @(Get-Process FluentSearch -ErrorAction SilentlyContinue | Where-Object SessionId -eq $session)
if ($running) { $running | Stop-Process -Force; $running | Wait-Process -Timeout 15 -ErrorAction SilentlyContinue }

try {
    # The dll may still be locked for a moment after Fluent Search quits, so try again
    for ($i = 1; ; $i++) {
        try {
            # Every folder with this plugin is loaded, so move other versions (including the official one) away
            Get-ChildItem (Split-Path $dst) -Directory -ErrorAction SilentlyContinue |
                Where-Object { Test-Path "$($_.FullName)\$dll" } |
                ForEach-Object { Move-Item $_.FullName $backup; Write-Host "MOVED $($_.Name) to $backup" }
            New-Item -ItemType Directory -Force $dst | Out-Null
            Copy-Item "$src\*" $dst -Recurse -Force
            break
        }
        catch { if ($i -ge 20) { throw }; Start-Sleep -Milliseconds 500 }
    }
    Get-ChildItem $dst -Recurse -File | Unblock-File
    Write-Host "INSTALLED $dst (try $i)"
}
finally {
    # Start Fluent Search again, even if copying failed
    Start-Process explorer.exe "`"$exe`""
}
