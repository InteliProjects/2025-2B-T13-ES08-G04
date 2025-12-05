param(
    [string]$LogPath,
    [string[]]$AllowedDomains = @("*.metro.sp.gov.br", "*.azure.com", "*.microsoft.com", "*.openai.azure.com")
)

if (-not (Test-Path $LogPath)) {
    Write-Error "Arquivo de log nao encontrado: $LogPath"
    exit 1
}

$logs = Get-Content $LogPath | ConvertFrom-Json
$violations = @()

foreach ($entry in $logs) {
    $dest = $entry.destination
    $isAllowed = $false
    
    foreach ($domain in $AllowedDomains) {
        # Converte wildcard simples para regex
        $pattern = "^" + $domain.Replace(".", "\.").Replace("*", ".*") + "$"
        if ($dest -match $pattern) {
            $isAllowed = $true
            break
        }
    }

    if (-not $isAllowed) {
        $violations += $entry
        Write-Host "[VIOLACAO] Destino nao permitido detectado: $dest (Sensibilidade: $($entry.data_sensitivity))" -ForegroundColor Red
    }
}

if ($violations.Count -gt 0) {
    Write-Host "Total de violacoes encontradas: $($violations.Count)" -ForegroundColor Red
    exit 1
} else {
    Write-Host "Nenhuma violacao de trafego detectada. Todos os destinos sao homologados." -ForegroundColor Green
    exit 0
}
