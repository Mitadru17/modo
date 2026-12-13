$ErrorActionPreference = 'Stop'
try {
    $credential = ConvertTo-SecureString -String ([IO.File]::ReadAllText((Join-Path $PSScriptRoot 'gateway-key.dpapi')))
    try {
        $pointer = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($credential)
        try { Write-Output ([Runtime.InteropServices.Marshal]::PtrToStringBSTR($pointer)) }
        finally { [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($pointer) }
    } finally { $credential.Dispose() }
} catch {
    [Console]::Error.WriteLine('The encrypted local gateway credential could not be read by this Windows account.')
    exit 1
}