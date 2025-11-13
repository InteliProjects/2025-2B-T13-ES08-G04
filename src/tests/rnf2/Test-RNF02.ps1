# Teste Automatizado RNF02 — Rastreabilidade e Não Repúdio
# Objetivo: Verificar se 5 tipos de interações são registrados com integridade e encadeamento, e se adulteração é detectada.
# Critério de Aceite: 100% das 5 interações registradas; verificação retorna OK; tentativa de adulteração quebra verificação.

$scriptRoot = $PSScriptRoot
$writeScript = Join-Path $scriptRoot "Write-AuditLog.ps1"
$verifyScript = Join-Path $scriptRoot "Verify-AuditLog.ps1"
$auditDir = Join-Path $scriptRoot "..\\rnf2\\audit"

if(Test-Path $auditDir){ Remove-Item -Recurse -Force $auditDir }

$interacoes = @(
  @{ user="alice"; action="consulta_projeto"; meta="projeto=Energia5" },
  @{ user="bob"; action="gerar_relatorio"; meta="periodo=2025Q4" },
  @{ user="carol"; action="sugerir_melhoria"; meta="tipo=risco" },
  @{ user="dave"; action="aprovar_TAP"; meta="tapId=123" },
  @{ user="erin"; action="atualizar_status"; meta="status=em_andamento" }
)

Write-Host "[INFO] Gravando entradas de auditoria..."
foreach($i in $interacoes){
  & $writeScript -User $i.user -Action $i.action -Metadata $i.meta | Out-Null
}

Write-Host "[INFO] Verificando integridade inicial..."
& $verifyScript
$exitCode = $LASTEXITCODE
if($exitCode -ne 0){ Write-Error "Falha na verificacao inicial"; exit $exitCode }

# Simula adulteração: edita diretamente a primeira linha do log
Write-Host "[INFO] Simulando adulteracao na primeira entrada..."
$logFile = Join-Path $auditDir "audit-log.jsonl"
$lines = Get-Content $logFile -Encoding UTF8
if($lines.Count -gt 0){
  $tampered = $lines[0].Replace("consulta_projeto","consulta_projeto_alterada")
  $lines[0] = $tampered
  $lines | Set-Content -Path $logFile -Encoding UTF8
}

Write-Host "[INFO] Verificando integridade apos adulteracao (espera falha)..."
& $verifyScript
$exitCode2 = $LASTEXITCODE
if($exitCode2 -eq 0){ Write-Error "Teste falhou: adulteracao nao detectada"; exit 3 } else { Write-Host "[OK] Adulteracao detectada conforme esperado." -ForegroundColor Green }

Write-Host "[SUCESSO] RNF02 atendido: registros imutaveis e deteccao de alteracao funcionando."
