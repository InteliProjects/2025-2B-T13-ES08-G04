param(
  [Parameter(Mandatory=$false)][string]$LogDir
)

if(-not $LogDir){ $LogDir = Join-Path $PSScriptRoot "..\\rnf2\\audit" }
$logFile = Join-Path $LogDir "audit-log.jsonl"
$indexFile = Join-Path $LogDir "audit-index.json"

if(!(Test-Path $logFile)){
  Write-Error "Arquivo de log nao encontrado: $logFile"; exit 2
}

$secret = "CHANGE_ME_SECRET_KEY"
$hmacObj = New-Object System.Security.Cryptography.HMACSHA256
$hmacObj.Key = [Text.Encoding]::UTF8.GetBytes($secret)

$lines = Get-Content -Path $logFile -Encoding UTF8
$prevHash = "GENESIS"
$lineNo = 0
$ok = $true

foreach($line in $lines){
  $lineNo++
  try {
    $obj = $line | ConvertFrom-Json
  } catch {
    Write-Host "[ERRO] Linha $lineNo invalida (JSON)." -ForegroundColor Red
    $ok = $false; continue
  }

  # Recalcula HMAC e confere
  $dataJson = ($obj.data | ConvertTo-Json -Depth 5 -Compress)
  $calcHmac = [System.Convert]::ToBase64String($hmacObj.ComputeHash([Text.Encoding]::UTF8.GetBytes($dataJson)))
  if($calcHmac -ne $obj.hmac){
    Write-Host "[ERRO] Linha $lineNo com HMAC invalido (provavel adulteracao)." -ForegroundColor Red
    $ok = $false
  }

  # Verifica encadeamento de hash
  if($obj.data.prevHash -ne $prevHash){
    Write-Host "[ERRO] Linha $lineNo com prevHash inesperado (cadeia quebrada)." -ForegroundColor Red
    $ok = $false
  }

  # Atualiza prevHash a partir do hash da linha
  $lineHash = [System.Convert]::ToBase64String((New-Object System.Security.Cryptography.SHA256Managed).ComputeHash([Text.Encoding]::UTF8.GetBytes($line)))
  $prevHash = $lineHash
}

if($ok){
  Write-Host "[OK] Log integro e encadeamento valido. Entradas: $lineNo." -ForegroundColor Green
  exit 0
} else {
  Write-Host "[FALHA] Inconsistencias detectadas no log." -ForegroundColor Red
  exit 1
}
