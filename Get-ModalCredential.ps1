$ErrorActionPreference = 'Stop'
try {
    $credential = ConvertTo-SecureString -String ([IO.File]::ReadAllText((Join-Path $PSScriptRoot 'modal-token.dpapi')))
    try {
        $pointer = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($credential)
        try { Write-Output ([Runtime.InteropServices.Marshal]::PtrToStringBSTR($pointer)) }
        finally { [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($pointer) }
    } finally { $credential.Dispose() }
} catch {
    [Console]::Error.WriteLine('The encrypted Modal credential could not be read by this Windows account. Failure: ' + $_.Exception.GetType().Name + ' at helper line ' + $_.InvocationInfo.ScriptLineNumber)
    exit 1
}