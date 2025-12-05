# Show-RNF02Report.ps1
# Gera relatório visual ASCII da performance do RNF02 no terminal, baseado nas métricas geradas pelo teste.

param(
    [string]$MetricsFile = (Join-Path $PSScriptRoot "\audit\rnf02-metrics.json")
)

if (-not (Test-Path $MetricsFile)) {
    Write-Host "[ERRO] Arquivo de métricas não encontrado: $MetricsFile" -ForegroundColor Red
    Write-Host "Execute 'Test-RNF02.ps1' primeiro para gerar os dados."
    exit 1
}

$metrics = Get-Content $MetricsFile | ConvertFrom-Json

# Cabecalho
Write-Host "`n=================================================================" -ForegroundColor Cyan
Write-Host "          RELATORIO DE PERFORMANCE - RNF02                      " -ForegroundColor Cyan
Write-Host "          Rastreabilidade e Nao Repudio                         " -ForegroundColor Cyan
Write-Host "=================================================================`n" -ForegroundColor Cyan

# Status Geral
$status = $metrics.relatorio_auditoria.status_rnf
$color = if($status -eq "ATENDIDO") { "Green" } else { "Red" }
Write-Host "STATUS GERAL: $status" -ForegroundColor $color
Write-Host ""

# Métricas de Auditoria
Write-Host "[METRICAS DE AUDITORIA]" -ForegroundColor Yellow
Write-Host "-----------------------------------------------------------------"
Write-Host "  Taxa de Sucesso Geral:   $($metrics.metricas_auditoria.taxa_sucesso_geral)"
Write-Host "  Falhas de Registro:      $($metrics.metricas_auditoria.falhas_registro)"
Write-Host "  Tentativas de Alteração: $($metrics.metricas_auditoria.tentativas_alteracao)"
Write-Host "  Detecção de Adulteração: $($metrics.metricas_auditoria.deteccao_adulteracao)"
Write-Host ""

# Detalhamento
Write-Host "[DETALHAMENTO DE ESTADOS]" -ForegroundColor Yellow
Write-Host "-----------------------------------------------------------------"
Write-Host "  Logs Registrados: $($metrics.relatorio_auditoria.detalhamento_estados.Log_Registrado) / $($metrics.relatorio_auditoria.detalhamento_estados.Total_Esperado)"
Write-Host ""

# Validação de Eventos
Write-Host "[VALIDACAO DE EVENTOS]" -ForegroundColor Yellow
Write-Host "-----------------------------------------------------------------"
$events = $metrics.relatorio_auditoria.validacao_eventos
foreach($prop in $events.PSObject.Properties) {
    Write-Host "  $($prop.Name): $($prop.Value)" -ForegroundColor Green
}
Write-Host ""

# Avaliação do Sistema
Write-Host "[AVALIACAO DO SISTEMA]" -ForegroundColor Yellow
Write-Host "-----------------------------------------------------------------"
Write-Host "  Integridade dos Registros: $($metrics.avaliacao_sistema_logs.integridade_registros)"
Write-Host "  Resiliência a Falhas:      $($metrics.avaliacao_sistema_logs.resiliencia_falhas)"
Write-Host ""


