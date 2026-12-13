$ErrorActionPreference='Stop'
if (-not (Test-Path -LiteralPath (Join-Path $PSScriptRoot 'modal-token.dpapi'))) { exit 0 }
try {
    $env:MODAL_PROXY_TOKEN = & (Join-Path $PSScriptRoot 'Get-ModalCredential.ps1')
    $env:MODAL_GATEWAY_AUTHORIZATION = 'Bearer ' + $env:MODAL_PROXY_TOKEN
    $env:LITELLM_MASTER_KEY = & (Join-Path $PSScriptRoot 'Get-GatewayCredential.ps1')
    $env:PYTHONUTF8 = '1'
    $env:PYTHONIOENCODING = 'utf-8'
    $env:LITELLM_LOG = 'CRITICAL'
    $env:LITELLM_DISABLE_LOAD_DOTENV = 'true'
    $env:LITELLM_LOCAL_MODEL_COST_MAP = 'true'
    Set-Location -LiteralPath $PSScriptRoot
    $server = Join-Path $PSScriptRoot 'Gateway\Scripts\litellm.exe'
    & $server --config (Join-Path $PSScriptRoot 'Gateway.yaml') --host 127.0.0.1 --port 42619 --num_workers 1 *> $null
    exit $LASTEXITCODE
} finally {
    Remove-Item Env:MODAL_PROXY_TOKEN,Env:MODAL_GATEWAY_AUTHORIZATION,Env:LITELLM_MASTER_KEY -ErrorAction SilentlyContinue
}