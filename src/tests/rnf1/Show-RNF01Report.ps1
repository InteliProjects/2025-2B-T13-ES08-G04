param(
    [string]$LogPath = "$PSScriptRoot\logs\network-traffic.json"
)

Write-Host "=== RELATORIO DE CONFORMIDADE RNF01 (CONFIDENCIALIDADE) ===" -ForegroundColor Cyan
Write-Host "Verificando logs de trafego de rede em: $LogPath"
Write-Host "-----------------------------------------------------------"

if (-not (Test-Path $LogPath)) {
    Write-Error "Arquivo de log nao encontrado. Execute Test-RNF01.ps1 primeiro para gerar dados."
    exit 1
}

$scriptRoot = $PSScriptRoot
$checkScript = Join-Path $scriptRoot "Check-NetworkTraffic.ps1"

& $checkScript -LogPath $LogPath

if ($LASTEXITCODE -eq 0) {
    Write-Host "-----------------------------------------------------------"
    Write-Host "STATUS: CONFORME" -ForegroundColor Green
    Write-Host "Todos os dados sensiveis foram processados dentro do tenant homologado."
} else {
    Write-Host "-----------------------------------------------------------"
    Write-Host "STATUS: NAO CONFORME" -ForegroundColor Red
    Write-Host "ALERTA: Detectado vazamento de dados para servicos externos nao autorizados."
}
