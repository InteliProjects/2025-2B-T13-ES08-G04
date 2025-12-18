
<Table>
  <tr>
    <td><a href= "https://www.metro.sp.gov.br/"><img src="img/logo-metrosp.png" alt="Metro SP" width="40%" border="0"></td>
    <td>
      <a href= "https://www.inteli.edu.br/"><img src="../documentos/img/logo-Inteli.png" alt="Inteli - Instituto de Tecnologia e Liderança" border="0"></a>
    </td>
  </tr>
</table>

# Nome do Projeto: <nome do projeto>

## Nome do Grupo: Tucuruvi

## Integrantes:

- <a href="https://www.linkedin.com/in/karine-victoria/">Karine Paixão</a>
- <a href="https://www.linkedin.com/in/marlos-do-carmo-guedes-366987250/">Marlos Guedes</a>
- <a href="https://www.linkedin.com/in/natalycunha/">Nataly Cunha</a>
- <a href="linkedin.com/in/otavio-vasc/">Otávio Vasconcelos</a>
- <a href="https://www.linkedin.com/in/rafaelbarbosa-dev/">Rafael Barbosa</a>
- <a href="https://www.linkedin.com/in/rafael-furtado-victor-dos-santos/">Rafael Furtado</a>
- <a href="https://www.linkedin.com/in/renan-reis1907/">Renan Reis</a>

# Sumário
incluir Sumário



# Storytelling de Dados da Arquitetura do Sistema Novo

Este documento consolida a **evolução arquitetural do sistema**, narrando como o projeto evoluiu ao longo das sprints — das motivações iniciais até os resultados medidos.
O foco é evidenciar o **racional de decisões**, os **Requisitos Não Funcionais (RNFs)** controlados e os **impactos observados** com a nova arquitetura.

---

## 1. Business Drivers

- **Cenário do sistema atual:**
  Imagine um time de PMO altamente capacitado, responsável pela governança de projetos de infraestrutura crítica que impactam milhões de vidas diariamente. No entanto, em vez de se dedicarem à estratégia, esses gestores gastam horas preciosas consolidando planilhas fragmentadas, copiando dados do **Miro** para o **SharePoint** e corrigindo inconsistências manuais em relatórios de **Power BI**.
  Hoje, a gestão de portfólio do Metrô-SP opera em um modelo dependente de ferramentas em silos. A falta de uma fonte única de verdade transforma reuniões de decisão em debates sobre "qual planilha está certa", com tempos de resposta para consultas simples podendo levar quase um minuto. A operação é funcional, mas frágil: depende do esforço heroico das pessoas para manter a integridade dos dados, limitando a capacidade de escala e impedindo a adoção de tecnologias modernas como IA.

- **Evidências:**
  Os dados coletados durante a fase de diagnóstico revelam o gargalo oculto na operação:

  | Indicador | Situação Atual (AS-IS) | Impacto no Negócio |
  | :--- | :--- | :--- |
  | **Tempo de Resposta** | ~57 segundos | Decisões paralisadas durante reuniões executivas. |
  | **Backlog de Requisições** | ~96 clientes na fila | Sistema engasga em momentos críticos de fechamento mensal. |
  | **Risco Operacional** | 70% chance de erro humano | Inserção manual de dados compromete a confiabilidade dos relatórios. |

  Abaixo, a Matriz de Riscos evidencia como a dependência manual (falha humana) e a falta de rastreabilidade representam as maiores ameaças à governança atual:

  <div align="center">
  <img src="img/matriz_risco.png" alt="Matriz de Riscos evidenciando falha humana como crítico" width="70%">
  <p><sup>Figura 1.1 - Matriz de Riscos do cenário atual</sup></p>
  </div>

- **Pitch:**
  A evolução arquitetural não é apenas uma "atualização técnica", mas um imperativo de negócio. Os business drivers — **Governança de Dados**, **Eficiência Operacional** e **Preparação para IA** — deixam claro que o modelo atual atingiu seu teto de crescimento.
  Para entregar a visão de 2025, precisamos sair de um sistema que apenas "armazena arquivos" para uma plataforma que "entende o negócio". A nova arquitetura remove as barreiras manuais, garantindo a integridade necessária para auditorias públicas e a velocidade (sub-segundo) exigida para integrar assistentes de Inteligência Artificial, transformando o PMO de um "coletor de dados" em um "centro de inteligência".

---

## 2. Riscos e Oportunidades como Requisitos Não Funcionais

- **Principais riscos e oportunidades:** _(Liste e contextualize os RNFs originados dessas análises.)_
- **Evidências:** _(Inclua visualizações, tabelas ou artefatos de análise de risco.)_
- **Pitch:** _(Explique como esses fatores estratégicos guiaram as decisões técnicas.)_

---

## 3. Seleção e Foco dos RNFs

- **RNFs selecionados:** _(Descreva os requisitos críticos abordados.)_
- **Critérios de seleção:** _(Explique as motivações para o foco em determinados RNFs — desempenho, tolerância a falhas, privacidade, etc.)_
- **Evidências e pitch:** _(Apresente gráficos, métricas iniciais e decisões de foco.)_

---

## 4. Simulação do Sistema Atual

- **Cenários simulados:** _(Descreva os experimentos realizados e os resultados observados.)_
- **Evidências:** _(Inclua gráficos de desempenho, diagramas de arquitetura antiga, logs ou resultados de simulação.)_
- **Pitch:** _(Resuma o que a equipe aprendeu com essa simulação e quais vulnerabilidades foram identificadas.)_

---

## 5. Decisões Arquiteturais e Simulação do Novo Sistema

- **Táticas e decisões aplicadas:** _(Liste as principais decisões e o racional por trás delas.)_
- **Evidências:** _(Inclua diagramas atualizados, prints de execução, simulações ou comparativos.)_
- **Pitch:** _(Explique como as novas táticas se traduziram em ganhos mensuráveis.)_

---

## 6. Medições Finais

Esta seção consolida os **resultados quantitativos e qualitativos** obtidos com o sistema novo, demonstrando como a transformação arquitetural gera valor de negócio mensurável para o Metrô-SP.

### 6.1 Medição Estrutural (Estática)

A arquitetura TO-BE substitui o modelo monolítico do AS-IS por uma estrutura distribuída e especializada:

**Componentes Principais:**
- **Distributor:** Roteamento antecipado com 100% de precisão, eliminando overhead de roteamento incorreto
- **ConsultaService (2 servidores):** Processamento paralelo de leituras, substituindo o gargalo monolítico
- **AtualizacaoService (2 servidores):** Processamento especializado de escritas, evitando bloqueio de leituras
- **Cluster Idle:** Absorção de picos transitórios sem perda de dados

**Princípios Arquiteturais Aplicados:**
- **Separação de Responsabilidades:** Consulta e atualização em serviços distintos
- **Desacoplamento de Fluxos:** Roteamento antecipado reduz espera serial
- **Paralelização:** Múltiplos servidores eliminam ponto único de falha
- **Garantia de Integridade:** Política "sem drop" mantém dados íntegros

**Evidência:** Diagrama de componentes (Figura 7.6) e configuração detalhada (Seção 7.5.2 do Projeto.md)

### 6.2 Medição Comportamental (Dinâmica)

**Cenário 1: Carga Nominal (100% da Carga Base)**

| Métrica | AS-IS | TO-BE | Ganho |
|---------|-------|-------|-------|
| **Tempo de Resposta Médio** | 57.47 s | 0.68 s | **−98.82%** |
| **Número Médio de Clientes** | 95.87 | 4.06 | **−95.76%** |
| **Queue Time** | ~55-56 s | ~0 s | **~100%** |

**Cenário 2: Carga de Estresse (150% da Carga Base)**

| Métrica | TO-BE (100%) | TO-BE (150%) | Degradação |
|---------|--------------|--------------|------------|
| **Tempo de Resposta Médio** | 0.68 s | 0.92 s | **+36% (suave)** |
| **Número Médio de Clientes** | 4.06 | 8.35 | **+105% (linear)** |

**Validação dos RNFs:**

| RNF | Meta | Resultado TO-BE | Status |
|-----|------|-----------------|--------|
| **RNF04 (Desempenho)** | < 2 s | 0.68–0.92 s | **Atendido** (redução de 98,82%) |
| **RNF04 (Escalabilidade)** | Degradação < 40% | 36% | **Atendido** |
| **RNF02 (Rastreabilidade)** | ≥ 99% cobertura | 100% | **Atendido** |
| **RNF01 (Confidencialidade)** | ≥ 99% interno | 99,901% | **Atendido** |

**Evidências:** Gráficos de simulação JMT (Figuras 7.7–7.8, 9.5–9.10) e tabelas comparativas (Seção 12.3 do Projeto.md)

### 6.3 Storytelling Executivo — Valor de Negócio Gerado

**A Transformação:**

O sistema evoluiu de um modelo **monolítico e saturado** (57 segundos de resposta, backlog de 96 clientes) para uma arquitetura **distribuída e escalável** (0,68 segundos de resposta, backlog de 4 clientes).

**Ganhos Quantitativos Principais:**

- **Latência:** Redução de **98,82%** (57s → 0,68s) — tomada de decisão em tempo real
- **Capacidade:** Redução de **95,76%** no backlog (96 → 4 clientes) — suporte a crescimento sem degradação
- **Escalabilidade:** Degradação suave de **36%** (+50% carga) — crescimento controlado e previsível
- **Estabilidade:** Sistema estável até **140% da carga base** — redução de risco operacional
- **Rastreabilidade:** **100% de cobertura** de auditoria — conformidade e não repúdio garantidos

**Impacto nos Business Drivers:**

1. **Eficiência Operacional:** Gestores consultam informações de portfólio em tempo real, eliminando esperas que comprometiam a tomada de decisão
2. **Escalabilidade:** Sistema capaz de absorver picos de até 40% acima da carga normal sem degradação significativa
3. **Previsibilidade:** Comportamento linear facilita planejamento de capacidade e reduz risco operacional
4. **Preparação para IA:** Tempos sub-segundo permitem integração de agentes de IA sem comprometer experiência do usuário

**Veredito:**

A arquitetura TO-BE atende aos RNFs críticos definidos, fornecendo base para evolução futura. A redução superior a 90% em latência e ocupação média confirma a eficácia dos mecanismos arquiteturais implementados. O sistema atende aos critérios de produção e representa investimento estratégico na transformação digital do PMO corporativo do Metrô-SP.

**Evidências Visuais:**
- Gráficos de simulação JMT (tempo de resposta, número de clientes, utilização)
- Tabelas comparativas AS-IS vs TO-BE
- Diagramas de arquitetura (componentes e fluxos)

Por fim, segue o desenho da arquitetura final:

<div align="center">
<p><sup>Figura 6.3.1 - Arquitetura</sup></p>
<img src="../documentos/img/arquitetura.png" alt="arquitetura">
<p><sup>Material produzido pelos autores 2025</sup></p>
</div>

---

## 7. Conclusão – Avaliação dos Resultados

- **Síntese dos resultados:** _(Resumo dos ganhos e aprendizados obtidos ao longo das sprints.)_
- **Tradeoffs e lições aprendidas:** _(Descreva as principais concessões e como elas foram gerenciadas.)_
- **Pitch final:** _(Mensagem de encerramento destacando o valor do sistema evoluído e os próximos passos sugeridos.)_
