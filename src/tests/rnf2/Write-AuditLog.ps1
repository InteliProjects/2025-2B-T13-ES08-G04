param(
  [Parameter(Mandatory=$true)][string]$User,
  [Parameter(Mandatory=$true)][string]$Action,
  [Parameter(Mandatory=$false)][string]$Metadata
)

# Diretório e arquivo de log (append-only). Ajuste conforme necessidade.
$logDir = Join-Path $PSScriptRoot "..\audit"
if(!(Test-Path $logDir)){ New-Item -ItemType Directory -Path $logDir | Out-Null }
$logFile = Join-Path $logDir "audit-log.jsonl"
$indexFile = Join-Path $logDir "audit-index.json"

# Carrega último hash para encadeamento (blockchain-like simplificado)
$prevHash = "GENESIS"
if(Test-Path $indexFile){
  try {
    $index = Get-Content $indexFile -Raw | ConvertFrom-Json
    $prevHash = $index.lastHash
  } catch { $prevHash = "GENESIS" }
}

$timestamp = (Get-Date).ToString("o")

# Estrutura de entrada
$entry = [ordered]@{
  user = $User
  action = $Action
  metadata = $Metadata
  ts = $timestamp
  prevHash = $prevHash
}

# Serializa entrada
$json = ($entry | ConvertTo-Json -Depth 4 -Compress)

# Calcula HMAC (chave simulada para PoC) — em produção usar secret seguro
$secret = "CHANGE_ME_SECRET_KEY"
$hmacObj = New-Object System.Security.Cryptography.HMACSHA256
$hmacObj.Key = [Text.Encoding]::UTF8.GetBytes($secret)
$hmacBytes = $hmacObj.ComputeHash([Text.Encoding]::UTF8.GetBytes($json))
$hmac = [System.Convert]::ToBase64String($hmacBytes)

# Registro final com assinatura
$record = [ordered]@{
  data = $entry
  hmac = $hmac
}

# Append-only write com bloqueio compartilhado
$recordLine = ($record | ConvertTo-Json -Depth 5 -Compress)
Add-Content -Path $logFile -Value $recordLine -Encoding UTF8

# Atualiza índice com último hash calculado do registro
$lastHash = [System.Convert]::ToBase64String((New-Object System.Security.Cryptography.SHA256Managed).ComputeHash([Text.Encoding]::UTF8.GetBytes($recordLine)))
$indexObj = [ordered]@{ lastHash = $lastHash; updatedAt = $timestamp }
$indexObj | ConvertTo-Json -Depth 3 | Set-Content -Path $indexFile -Encoding UTF8

Write-Host "[OK] Registro de auditoria escrito. HashEncadeado=$lastHash"
