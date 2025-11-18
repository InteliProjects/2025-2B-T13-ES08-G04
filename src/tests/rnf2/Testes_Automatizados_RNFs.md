# Testes Automatizados — RNF02 (Rastreabilidade e Não Repúdio)

Este documento consolida o plano e os resultados exclusivamente do RNF02: garantir que interações críticas sejam registradas em log imutável com não repúdio, detectando qualquer adulteração.

Obs: onde números reais ainda não existem, este docs traz templates prontos e critérios objetivos de aceite focados no RNF02.

---

## 1 Mapa de Testes Automatizados (RNF02)

Panorama dos testes automatizados alinhado ao RNF02, cenários, massa, métricas e critérios de aceite.

### 1.1 Matriz de cobertura (RNF02 x Cenário x Métrica)

| ID | RNF | Tática/Componente | Cenário de Simulação | Tipo de Teste | Massa de Teste | Métricas-chave | Critérios de Aceite | Cobertura |
|----|-----|--------------------|----------------------|---------------|----------------|----------------|---------------------|-----------|
| RNF02-Test | Rastreabilidade/Não Repúdio | HMAC+SHA256, Encadeamento prevHash, Índice de auditoria | 5 interações válidas + adulteração simulada da 1ª linha | Segurança/Confiabilidade | 5 eventos | verificação HMAC, integridade da cadeia, MTTD (ms) | 100% verificação OK antes; falha detectada após adulteração; MTTD < 1000 ms | 100% |

### 1.2 Suite e caso de teste

- Suite S-RNF02-Audit: valida campos mínimos, encadeamento prevHash, HMAC de cada linha e detecção de adulteração.
- Caso RNF02-Test: executa 5 interações, verifica integridade, adultera 1ª linha e confirma detecção.

Cada caso deve possuir: ID, pré-condições, passos, massa, asserts, critério de aceite e rastro (link para execução/relatório).

---

## 2 Registros de Testes Automatizados (RNF02)

Resultados por execução, contendo sucessos, falhas, comportamentos inesperados e artifacts (logs/prints/dashboards) para auditoria.

### 2.1 Esquema de registro (padrão para RNF02)

```json
{
  "testRunId": "2025-11-12T08:30Z-001",
  "pipeline": "ci-rnf02",
  "environment": "QA",
  "suites": [
    {
      "suiteId": "S-RNF02-Audit",
      "cases": [
        {
          "caseId": "RNF02-Test",
          "rnfs": ["Rastreabilidade", "Não Repúdio"],
          "status": "passed",
          "metrics": {
            "events_written": 5,
            "verify_status_initial": "ok",
            "tamper_injected": true,
            "verify_status_after_tamper": "failed",
            "tamper_detection": 1,
            "mttd_ms": 320
          },
          "artifacts": {
            "rawLogPath": "src/tests/rnf2/audit/audit-log.jsonl",
            "indexPath": "src/tests/rnf2/audit/audit-index.json",
            "runOutput": "src/tests/rnf2/last-run.txt"
          },
          "timestamps": { "start": "2025-11-12T08:31Z", "end": "2025-11-12T08:31:02Z" }
        }
      ]
    }
  ]
}
```

Campos mínimos: testRunId, environment, suiteId/caseId, rnfs[], status, métricas RNF02, artifacts, timestamps.

### 2.2 Tabela de resultados (última execução — RNF02)

| Caso | Status | Eventos gravados | Verificação inicial | Adulteração simulada | MTTD (ms) | Observações |
|------|--------|------------------|---------------------|----------------------|-----------|-------------|
| RNF02-Test | passed | 5 | OK | Detectada | < 1000 | Cadeia HMAC+SHA256 válida antes da adulteração |

Use anotações para comportamentos inesperados (linhas fora de ordem, timestamps inválidos, divergência de prevHash), vinculando issues.

### 2.3 Gráficos e dashboards recomendados (RNF02)

- Integridade: linhas válidas vs inválidas por execução.
- Detecção: tentativas de adulteração detectadas vs não detectadas.
- Tempo: distribuição do tempo de verificação (ms) e MTTD.
- Volume: eventos por tipo de ação e por usuário (amostrado).

Ferramentas: Power BI / Grafana / Application Insights. Persistir prints/links nos “artifacts”.

---

## 3 Avaliação de Resultados e Limites (RNF02)

Análise comparando metas e resultados do RNF02, com identificação de lacunas e melhorias.

### 3.1 Metas vs resultados (template RNF02)

| Métrica | Meta | Resultado Atual | Gap | Situação |
|--------|------|------------------|-----|----------|
| Cobertura de registro | 100% |  |  | (OK/Alerta/Crítico) |
| Integridade HMAC+cadeia | 100% OK |  |  |  |
| Detecção de adulteração | 100% |  |  |  |
| MTTD (ms) | < 1000 |  |  |  |
| Campos mínimos presentes | 100% |  |  |  |

---

## 4 Avaliação dos Riscos (RNF02)

Revisão dos riscos associados à rastreabilidade e não repúdio.

### 4.1 Matriz de riscos (pós-teste — RNF02)

| Categoria | Risco (origem em `Projeto.md` §2.2) | Evidência de Teste | Prob. (antes → depois) | Impacto (antes → depois) | Risco Residual | Mitigação / Próximos Passos |
|-----------|--------------------------------------|--------------------|-------------------------|---------------------------|----------------|-------------------------------|
| Governança/Dados | Baixa rastreabilidade | RNF02-Test: verificação 100% OK | 90% → 10% | Muito Alto → Baixo | Baixo | WORM + auditoria contínua |
| Segurança | Chave HMAC exposta | RNF02-Test: uso de chave local | 20% → 10% | Alto → Moderado | Médio | Key Vault + rotação |
| Operacional | Relógios desincronizados (timestamps) | RNF02-Test: timestamps locais | 30% → 15% | Moderado → Baixo | Baixo | NTP + validação de carimbo de tempo |

### 4.2 Critérios de aceitação da mitigação

- Evidência automatizada anexada ao registro de execução (artifacts com logs/prints).
- Risco residual abaixo de limiar definido (ex.: prob*impacto < “Médio”).
- Auditoria verificável (hash, carimbo de tempo, vínculo a issue/PR).

---

## Apêndice A — Procedimento e Scripts (RNF02)

### A. Objetivo
Verificar: (1) Registro completo (campos mínimos); (2) Encadeamento de hashes (prevHash) preservando ordem; (3) HMAC impedindo adulteração silenciosa; (4) Detecção de manipulação.

### B. Scripts Criados (PowerShell)
Localizados em `src/tests/rnf2/`:
- `Write-AuditLog.ps1`: grava entrada em `audit/audit-log.jsonl`, calcula HMAC e encadeia hash (prevHash + SHA256 da linha).
- `Verify-AuditLog.ps1`: percorre cada linha, recalcula HMAC e verifica sequência prevHash.
- `Test-RNF02.ps1`: orquestra 5 interações, valida integridade e simula adulteração da primeira linha para assegurar detecção.

### C. Estrutura do Registro (JSONL)
Cada linha contém:
```json
{"data":{"user":"alice","action":"consulta_projeto","metadata":"projeto=Energia5","ts":"2025-11-12T10:00:00.0000000Z","prevHash":"GENESIS"},"hmac":"<BASE64>"}
```
Campos obrigatórios: user, action, metadata, ts (ISO 8601), prevHash, hmac.

### D. Critério de Aceite
- 5 eventos registrados sem falha.
- Verificação inicial retorna código 0 (OK).
- Após adulteração intencional, verificação retorna código != 0 e mensagem de erro de HMAC ou cadeia.
- Mensagem final: "RNF02 atendido".

### E. Execução (PowerShell)
Passos para reexecutar:
```powershell
cd c:\Users\Inteli\Documents\2025-2B-T13-ES08-G04\src\tests\rnf2
powershell -NoProfile -ExecutionPolicy Bypass -File .\Test-RNF02.ps1
```
Saída esperada:
```
[INFO] Gravando entradas de auditoria...
[INFO] Verificando integridade inicial...
[OK] Log íntegro e encadeamento válido. Entradas: 5.
[INFO] Simulando adulteração na primeira entrada...
[INFO] Verificando integridade após adulteração (espera falha)...
[ERRO] Linha 1 com HMAC inválido (provável adulteração).
[OK] Adulteração detectada conforme esperado.
[SUCESSO] RNF02 atendido: registros imutáveis e detecção de alteração funcionando.
```

### G. Métricas Derivadas
- Cobertura de auditoria: 100% dos eventos do teste registrados.
- Tempo de detecção de adulteração (MTTD): < 1s.
- Tentativas de alteração detectadas: 1/1 (100%).

Este teste materializa o template de RNF02 do `Quadro 4.1.1` e pode ser integrado ao fluxo de evidências em §11/§12 de `Projeto.md`.

---

## Apêndice B — Relatório Visual de Performance (RNF02)

### A. Objetivo
Exibir de forma visual no terminal as métricas de performance do RNF02: integridade HMAC, cobertura, distribuição de eventos por ação e por usuário.

### B. Script de Relatório
Localizado em `src/tests/rnf2/Show-RNF02Report.ps1`:
- Analisa o log de auditoria (`audit-log.jsonl`)
- Valida HMAC de cada entrada
- Gera gráficos ASCII de barras para integridade e cobertura
- Exibe distribuição de eventos por ação e por usuário
- Determina status final: RNF02 atendido, adulteração detectada ou cobertura insuficiente

### C. Execução Rápida

#### Cenário 1: Gerar log limpo e visualizar relatório
```powershell
cd c:\Users\Inteli\Documents\2025-2B-T13-ES08-G04\src\tests\rnf2

# Limpa log antigo e gera 5 eventos válidos
Remove-Item audit -Recurse -Force -ErrorAction SilentlyContinue
.\Write-AuditLog.ps1 -User "alice" -Action "consulta_projeto" -Metadata "projeto=Energia5"
.\Write-AuditLog.ps1 -User "bob" -Action "gerar_relatorio" -Metadata "periodo=2025Q4"
.\Write-AuditLog.ps1 -User "carol" -Action "sugerir_melhoria" -Metadata "tipo=risco"
.\Write-AuditLog.ps1 -User "dave" -Action "aprovar_TAP" -Metadata "tapId=123"
.\Write-AuditLog.ps1 -User "erin" -Action "atualizar_status" -Metadata "status=em_andamento"

# Exibe relatório visual
.\Show-RNF02Report.ps1
```

**Saída esperada:**

<div align="center">
<sub> Resultado do teste automatizado do requisito</sub><br>
<img src="../../../documentos/img/resultados_rnf2.png" width="100%"><br>
<sup>Fonte: Material produzido pelos autores (2025)</sup>
</div>

#### Cenário 2: Executar teste completo (validação + adulteração + relatório)
```powershell
cd c:\Users\Inteli\Documents\2025-2B-T13-ES08-G04\src\tests\rnf2

# Executa teste automatizado completo
.\Test-RNF02.ps1
```

Este comando:
1. Limpa log anterior
2. Grava 5 eventos válidos
3. Verifica integridade (deve passar)
4. Simula adulteração da 1ª linha
5. Verifica integridade novamente (deve falhar e detectar adulteração)
6. Confirma critério de aceite do RNF02

#### Cenário 3: Apenas visualizar relatório de log existente
```powershell
cd c:\Users\Inteli\Documents\2025-2B-T13-ES08-G04\src\tests\rnf2
.\Show-RNF02Report.ps1
```

### D. Interpretação das Métricas

| Métrica | Valor | Significado |
|---------|-------|-------------|
| Integridade | 100% (verde) | Todos os eventos com HMAC válido; log íntegro |
| Integridade | 80-99% (amarelo) | Adulteração parcial detectada; revisar eventos inválidos |
| Integridade | <80% (vermelho) | Adulteração grave; log comprometido |
| Cobertura | 100% (verde) | ≥5 eventos registrados (meta atingida) |
| Cobertura | <100% (amarelo/vermelho) | Menos de 5 eventos; cobertura insuficiente |

### E. Artifacts Gerados
- `audit/audit-log.jsonl`: log append-only com eventos e HMAC
- `audit/audit-index.json`: índice com último hash encadeado
- Saída do relatório: métricas visuais no terminal

### F. Integração com CI/CD (Futuro)
Para automação em pipeline:
```powershell
# Executar teste e capturar exit code
.\Test-RNF02.ps1
if ($LASTEXITCODE -ne 0) {
    Write-Error "RNF02 falhou: teste não passou"
    exit 1
}

# Gerar relatório e salvar em arquivo
.\Show-RNF02Report.ps1 > rnf02-report.txt
```
