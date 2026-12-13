$ErrorActionPreference = 'Stop'
foreach ($profile in 'Claude-3p', 'Claude') {
    $directory = Join-Path $env:LOCALAPPDATA "$profile\claude-code"
    if (-not (Test-Path -LiteralPath $directory)) { continue }
    $builds = Get-ChildItem -LiteralPath $directory -Directory |
        Where-Object { $_.Name -match '^\d+\.\d+\.\d+$' } |
        Sort-Object { [version]$_.Name } -Descending
    foreach ($build in $builds) {
        $exe = Get-ChildItem -LiteralPath $build.FullName -File -Recurse -Filter 'claude.exe' |
            Select-Object -First 1
        if ($exe) {
            [Console]::WriteLine($exe.FullName)
            exit 0
        }
    }
}
[Console]::Error.WriteLine('Claude Code was not found in the Claude Desktop installation.')
exit 1