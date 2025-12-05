# Teste Automatizado RNF01 — Confidencialidade e Tenant Homologado
# Objetivo: Garantir que dados sensíveis sejam processados apenas em ambientes homologados (whitelist).
# Critério de Aceite: Conexões para domínios fora da whitelist devem ser detectadas como violação.

$scriptRoot = $PSScriptRoot
$checkScript = Join-Path $scriptRoot "Check-NetworkTraffic.ps1"
$logDir = Join-Path $scriptRoot "logs"
$logFile = Join-Path $logDir "network-traffic.json"

if (-not (Test-Path $logDir)) { New-Item -ItemType Directory -Path $logDir | Out-Null }

# --- Cenário 1: Tráfego Seguro ---
Write-Host "`n[TESTE 1] Verificando trafego seguro (apenas destinos homologados)..." -ForegroundColor Cyan

$safeTraffic = @(
    @{ timestamp="2025-11-26T10:00:00Z"; source="app-server-01"; destination="api.metro.sp.gov.br"; data_sensitivity="high" },
    @{ timestamp="2025-11-26T10:01:00Z"; source="app-server-01"; destination="openai.azure.com"; data_sensitivity="high" },
    @{ timestamp="2025-11-26T10:02:00Z"; source="app-server-01"; destination="login.microsoft.com"; data_sensitivity="medium" }
)

$safeTraffic | ConvertTo-Json -Depth 2 | Set-Content $logFile

& $checkScript -LogPath $logFile
if ($LASTEXITCODE -eq 0) {
    Write-Host "[PASSOU] Trafego seguro validado corretamente." -ForegroundColor Green
} else {
    Write-Error "[FALHOU] O script detectou falso positivo em trafego seguro."
    exit 1
}

# --- Cenário 2: Tráfego Não Autorizado (Vazamento de Dados) ---
Write-Host "`n[TESTE 2] Simulando vazamento de dados para API publica nao homologada..." -ForegroundColor Cyan

$unsafeTraffic = $safeTraffic + @(
    @{ timestamp="2025-11-26T10:05:00Z"; source="app-server-01"; destination="api.public-ai-service.com"; data_sensitivity="high" }
)

# Reescreve o arquivo com a lista completa incluindo a violação
$unsafeTraffic | ConvertTo-Json -Depth 2 | Set-Content $logFile

& $checkScript -LogPath $logFile
if ($LASTEXITCODE -ne 0) {
    Write-Host "[PASSOU] Violacao de seguranca detectada corretamente." -ForegroundColor Green
} else {
    Write-Error "[FALHOU] O script NAO detectou a conexao para destino nao homologado."
    exit 1
}

Write-Host "`n[SUCESSO] RNF01 atendido: O sistema monitora e valida destinos de processamento de dados." -ForegroundColor Green
