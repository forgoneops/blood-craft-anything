& {
    $ErrorActionPreference = 'Stop'
    $asset = 'blood-craft-anything-windows-x86_64.exe'
    $base = 'https://github.com/forgoneops/blood-craft-anything/releases/latest/download'
    $bin = Join-Path $env:LOCALAPPDATA 'blood-craft-anything\bin'
    $exe = Join-Path $bin 'blood-craft-anything.exe'
    $stage = Join-Path ([IO.Path]::GetTempPath()) ([IO.Path]::GetRandomFileName())
    New-Item -ItemType Directory -Path $stage | Out-Null
    try {
        $file = Join-Path $stage $asset
        Invoke-WebRequest -UseBasicParsing -Uri "$base/$asset" -OutFile $file
        $manifest = Join-Path $stage 'SHA256SUMS.txt'
        Invoke-WebRequest -UseBasicParsing -Uri "$base/SHA256SUMS.txt" -OutFile $manifest
        $sums = Get-Content -LiteralPath $manifest
        $pattern = '^([A-Fa-f0-9]{64})  ' + [regex]::Escape($asset) + '$'
        $rows = @($sums | Where-Object { $_ -cmatch $pattern })
        if ($rows.Count -ne 1) { throw 'Missing or duplicate Windows checksum.' }
        if ((Get-FileHash -LiteralPath $file -Algorithm SHA256).Hash -ne $rows[0].Substring(0, 64)) {
            throw 'Windows SHA-256 mismatch.'
        }
        New-Item -ItemType Directory -Path $bin -Force | Out-Null
        Copy-Item -LiteralPath $file -Destination $exe -Force
    } finally {
        Remove-Item -LiteralPath $stage -Recurse -Force
    }
    $userPath = [Environment]::GetEnvironmentVariable('Path', 'User')
    if (($userPath -split ';') -notcontains $bin) {
        $newPath = (@($userPath, $bin) -ne '') -join ';'
        [Environment]::SetEnvironmentVariable('Path', $newPath.TrimStart(';'), 'User')
    }
    if (($env:Path -split ';') -notcontains $bin) { $env:Path = "$bin;$env:Path" }
    & $exe doctor
    if ($LASTEXITCODE -ne 0) { throw 'BloodCraft doctor failed.' }
}
