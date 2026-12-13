# TUI App user install for Windows PowerShell 5.1 and PowerShell 7
& {
    $ErrorActionPreference = 'Stop'
    $version = 'v0.2.1'
    $base = "https://github.com/rogeriosantos/tui-app-releases/releases/download/$version"
    $arch = if ($env:PROCESSOR_ARCHITEW6432) { $env:PROCESSOR_ARCHITEW6432 } else { $env:PROCESSOR_ARCHITECTURE }
    if ($env:OS -ne 'Windows_NT' -or $arch -ne 'AMD64') { throw 'TUI App requires Windows x64. For Linux and macOS use install.sh.' }
    $asset = 'tui-app-windows-x64.exe'
    $bin = if ($env:TUI_APP_BIN_DIR) { $env:TUI_APP_BIN_DIR } else { Join-Path $env:LOCALAPPDATA 'Programs\tui-app\bin' }
    $bin = [IO.Path]::GetFullPath($bin)
    $target = Join-Path $bin 'tui-app.exe'
    $tmp = Join-Path $bin ('.install-' + [guid]::NewGuid().ToString('N'))
    [IO.Directory]::CreateDirectory($tmp) | Out-Null
    $download = Join-Path $tmp $asset
    $ProgressPreference = 'SilentlyContinue'
    try {
        Write-Host "Downloading $asset $version"
        $manifest = Join-Path $tmp 'SHA256SUMS'
        Invoke-WebRequest -UseBasicParsing -Uri "$base/SHA256SUMS" -OutFile $manifest
        $expected = @(Get-Content -LiteralPath $manifest | ForEach-Object {
            if ($_ -match '^([a-fA-F0-9]{64})  tui-app-windows-x64\.exe$') { $Matches[1] }
        })
        if ($expected.Count -ne 1) { throw 'Missing or ambiguous SHA-256 checksum.' }
        Invoke-WebRequest -UseBasicParsing -Uri "$base/$asset" -OutFile $download
        if ((Get-FileHash -LiteralPath $download -Algorithm SHA256).Hash -ne $expected[0]) { throw 'SHA-256 mismatch. Installation stopped.' }
        & $download --self-test
        if ($LASTEXITCODE -ne 0) { throw 'The downloaded executable failed its self-test.' }
        if ([IO.File]::Exists($target)) {
            [IO.File]::Replace($download, $target, "$target.previous")
        } else {
            [IO.File]::Move($download, $target)
        }
    } finally {
        Remove-Item -LiteralPath $tmp -Recurse -Force -ErrorAction SilentlyContinue
    }
    $userPath = [Environment]::GetEnvironmentVariable('Path', 'User')
    if (($userPath -split ';') -notcontains $bin) {
        [Environment]::SetEnvironmentVariable('Path', ("$bin;$userPath").TrimEnd(';'), 'User')
    }
    if (($env:Path -split ';') -notcontains $bin) { $env:Path = "$bin;$env:Path" }
    Write-Host "Installed $version at $target"
    Write-Host 'Run tui-app in your project folder.'
}
