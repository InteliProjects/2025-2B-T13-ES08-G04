# Show-RNF02Report.ps1
# Gera relatório visual ASCII da performance do RNF02 no terminal

param(
    [string]$AuditDir = (Join-Path $PSScriptRoot "audit")
)

$logFile = Join-Path $AuditDir "audit-log.jsonl"
$indexFile = Join-Path $AuditDir "audit-index.json"

if (-not (Test-Path $logFile)) {
    Write-Host "[ERRO] Arquivo de log não encontrado: $logFile" -ForegroundColor Red
    exit 1
}

# Lê e analisa o log
$lines = Get-Content $logFile -Encoding UTF8
$totalEvents = $lines.Count
$eventsByAction = @{}
$eventsByUser = @{}
$validHMAC = 0
$invalidHMAC = 0

# Chave HMAC fixa (mesma do Write-AuditLog.ps1)
$secretKey = "CHANGE_ME_SECRET_KEY"
$hmac = [System.Security.Cryptography.HMACSHA256]::new([System.Text.Encoding]::UTF8.GetBytes($secretKey))

$prevHashExpected = "GENESIS"

foreach ($line in $lines) {
    try {
        $entry = $line | ConvertFrom-Json
        $action = $entry.data.action
        $user = $entry.data.user
        
        # Contadores por ação e usuário
        if (-not $eventsByAction.ContainsKey($action)) { $eventsByAction[$action] = 0 }
        $eventsByAction[$action]++
        
        if (-not $eventsByUser.ContainsKey($user)) { $eventsByUser[$user] = 0 }
        $eventsByUser[$user]++
        
        # Valida HMAC (precisa recalcular o JSON exatamente como foi gravado)
        $dataJson = ($entry.data | ConvertTo-Json -Compress -Depth 4)
        $computedHmac = [Convert]::ToBase64String($hmac.ComputeHash([System.Text.Encoding]::UTF8.GetBytes($dataJson)))
        
        if ($computedHmac -eq $entry.hmac) {
            $validHMAC++
        } else {
            $invalidHMAC++
        }
        
    } catch {
        Write-Warning "Linha inválida ignorada: $line"
    }
}

$hmac.Dispose()

# Calcula métricas
$integridadePercent = if ($totalEvents -gt 0) { [math]::Round(($validHMAC / $totalEvents) * 100, 1) } else { 0 }
$cobertura = if ($totalEvents -ge 5) { 100 } else { [math]::Round(($totalEvents / 5) * 100, 1) }

# Cabecalho
Write-Host "`n=================================================================" -ForegroundColor Cyan
Write-Host "          RELATORIO DE PERFORMANCE - RNF02                      " -ForegroundColor Cyan
Write-Host "          Rastreabilidade e Nao Repudio                         " -ForegroundColor Cyan
Write-Host "=================================================================`n" -ForegroundColor Cyan

# Secao: Metricas Gerais
Write-Host "[METRICAS GERAIS]" -ForegroundColor Yellow
Write-Host "-----------------------------------------------------------------"
Write-Host "  Total de eventos registrados: " -NoNewline
Write-Host "$totalEvents" -ForegroundColor Green
Write-Host "  Eventos com HMAC valido:       " -NoNewline
Write-Host "$validHMAC" -ForegroundColor $(if ($validHMAC -eq $totalEvents) { "Green" } else { "Red" })
Write-Host "  Eventos com HMAC invalido:     " -NoNewline
Write-Host "$invalidHMAC" -ForegroundColor $(if ($invalidHMAC -gt 0) { "Red" } else { "Green" })
Write-Host ""

# Grafico de Integridade
Write-Host "[GRAFICO DE INTEGRIDADE]" -ForegroundColor Yellow
Write-Host "-----------------------------------------------------------------"
$integrityBarLength = [math]::Round(($integridadePercent / 100) * 50)
$integrityBar = "#" * $integrityBarLength
$integrityEmpty = "-" * (50 - $integrityBarLength)
$integrityColor = if ($integridadePercent -eq 100) { "Green" } elseif ($integridadePercent -ge 80) { "Yellow" } else { "Red" }
Write-Host "  Integridade:  [" -NoNewline
Write-Host "$integrityBar" -ForegroundColor $integrityColor -NoNewline
Write-Host "$integrityEmpty" -ForegroundColor DarkGray -NoNewline
Write-Host "] $integridadePercent%" -ForegroundColor $integrityColor

$coberturaBarLength = [math]::Round(($cobertura / 100) * 50)
$coberturaBar = "#" * $coberturaBarLength
$coberturaEmpty = "-" * (50 - $coberturaBarLength)
$coberturaColor = if ($cobertura -eq 100) { "Green" } elseif ($cobertura -ge 80) { "Yellow" } else { "Red" }
Write-Host "  Cobertura:    [" -NoNewline
Write-Host "$coberturaBar" -ForegroundColor $coberturaColor -NoNewline
Write-Host "$coberturaEmpty" -ForegroundColor DarkGray -NoNewline
Write-Host "] $cobertura%" -ForegroundColor $coberturaColor
Write-Host ""

# Secao: Grafico de Eventos por Acao
Write-Host "[EVENTOS POR ACAO]" -ForegroundColor Yellow
Write-Host "-----------------------------------------------------------------"
$maxCount = ($eventsByAction.Values | Measure-Object -Maximum).Maximum
if ($maxCount -eq 0) { $maxCount = 1 }

foreach ($key in ($eventsByAction.Keys | Sort-Object)) {
    $count = $eventsByAction[$key]
    $barLength = [math]::Round(($count / $maxCount) * 40)
    $bar = "#" * $barLength
    $padding = " " * (30 - $key.Length)
    Write-Host "  $key$padding " -NoNewline
    Write-Host "$bar" -ForegroundColor Cyan -NoNewline
    Write-Host " $count" -ForegroundColor White
}
Write-Host ""

# Secao: Grafico de Eventos por Usuario
Write-Host "[EVENTOS POR USUARIO]" -ForegroundColor Yellow
Write-Host "-----------------------------------------------------------------"
$maxCountUser = ($eventsByUser.Values | Measure-Object -Maximum).Maximum
if ($maxCountUser -eq 0) { $maxCountUser = 1 }

foreach ($key in ($eventsByUser.Keys | Sort-Object)) {
    $count = $eventsByUser[$key]
    $barLength = [math]::Round(($count / $maxCountUser) * 40)
    $bar = "#" * $barLength
    $padding = " " * (30 - $key.Length)
    Write-Host "  $key$padding " -NoNewline
    Write-Host "$bar" -ForegroundColor Magenta -NoNewline
    Write-Host " $count" -ForegroundColor White
}
Write-Host ""

# Secao: Status Final
Write-Host "[STATUS RNF02]" -ForegroundColor Yellow
Write-Host "-----------------------------------------------------------------"
if ($integridadePercent -eq 100 -and $cobertura -eq 100) {
    Write-Host "  [OK] RNF02 ATENDIDO" -ForegroundColor Green
    Write-Host "    - 100% de integridade (HMAC valido)" -ForegroundColor Gray
    Write-Host "    - 100% de cobertura (>=5 eventos)" -ForegroundColor Gray
    Write-Host "    - Log imutavel e rastreavel" -ForegroundColor Gray
} elseif ($integridadePercent -lt 100) {
    Write-Host "  [ALERTA] ADULTERACAO DETECTADA" -ForegroundColor Red
    Write-Host "    - $invalidHMAC evento(s) com HMAC invalido" -ForegroundColor Red
    Write-Host "    - Violacao de nao repudio" -ForegroundColor Red
} elseif ($cobertura -lt 100) {
    Write-Host "  [ALERTA] COBERTURA INSUFICIENTE" -ForegroundColor Yellow
    Write-Host "    - Meta: 5 eventos | Atual: $totalEvents" -ForegroundColor Yellow
} else {
    Write-Host "  [INFO] STATUS PARCIAL" -ForegroundColor Yellow
}

Write-Host "`n-----------------------------------------------------------------"
Write-Host "Artifacts: $AuditDir" -ForegroundColor Gray
Write-Host ""

exit 0
