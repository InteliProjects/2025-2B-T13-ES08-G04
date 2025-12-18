# Histórico de Feedbacks e Revisões

Este documento registra os feedbacks recebidos durante as sprints e as respectivas ações corretivas implementadas.

## Sprint 1

### Feedback 1.1: Visão Arquitetural (ISO 10746)
- **Origem:** Professor/Avaliação
- **Nota:** 9
- **Descrição:** "Indica melhorias como precisão na busca de dados, usar agentes de IA ficou muito bom. A melhorar: como isso contribui para o business driver do metro? a precisão, confiabilidade contribui como?"
- **Ação Corretiva:** Refinada a seção de Business Drivers em `Projeto.md` para conectar explicitamente o uso de IA e precisão de dados aos objetivos estratégicos (eficiência, governança).
- **Status:** Concluído

### Feedback 1.2: Especificação de Requisitos (RNFs)
- **Origem:** Professor/Avaliação
- **Descrição:** "Requisitos NF Novo - OK. Sugestão de melhoria: mapeadas mas sem uma justificativa das escolhas e detalhar melhor as especificações. Exemplo, 24 x7 de disponibilidade de 85%, 99% etc."
- **Ação Corretiva:** Detalhados os SLAs em `Projeto.md` (Seção 2.2 - Oportunidades de melhoria dos SLAs) com métricas claras (ex: 99.5% disponibilidade).
- **Status:** Concluído

### Feedback 1.3: Visão Modelo Comportamental
- **Origem:** Professor/Avaliação
- **Nota:** 10
- **Descrição:** "Cenários com as situações de exceção e limites... Os cenários foram estabelecidos com base em quais elementos? Racional dos números é importante."
- **Ação Corretiva:** Adicionada justificativa dos volumes em `Projeto.md` (Seção 2.1 - Volumes) e detalhamento dos cenários de simulação.
- **Status:** Concluído

---

## Sprint 2

### Feedback 2.1: Diagnóstico ATAM
- **Origem:** Professor/Avaliação
- **Nota:** 7.5
- **Descrição:** "Um ponto forte, fazer um diagnóstico mapeando as táticas e os mecanismos dos RNFs... Monitoramento de tráfego de rede Inexistente 0%... Como assim?"
- **Ação Corretiva:** Revisada Seção 5 de `Projeto.md`. Clarificado que "Inexistente" refere-se à *ausência de controle sistêmico* atual, não à inexistência da rede. Mapeadas vulnerabilidades específicas.
- **Status:** Concluído

### Feedback 2.2: Solução Técnica do Sistema Novo
- **Origem:** Professor/Avaliação
- **Nota:** 7.5
- **Descrição:** "Rever o item 5.2, onde as táticas A, B e C são genéricas. Reorganizar por RNF... Os descritivos não se conectam como táticas de controle... resistir, detectar e recuperar não estão claros."
- **Ação Corretiva:** Reestruturada Seção 6 de `Projeto.md` e `arquitetura_final.md` para agrupar decisões por RNF e explicitar táticas de segurança/confiabilidade.
- **Status:** Concluído

### Feedback 2.3: Simulação do Novo Sistema
- **Origem:** Professor/Avaliação
- **Nota:** 7
- **Descrição:** "Especificação da SOLUÇÃO TÉCNICA exige o mapeamento para cada RNF... Simulação JMT sem explicitar os pontos de operação normal e de saturação."
- **Ação Corretiva:** Atualizada Seção 7.5 de `Projeto.md` e Seção 6 de `arquitetura_final.md` com tabelas de Carga Nominal vs Estresse para evidenciar saturação.
- **Status:** Concluído

---

## Sprint 3

### Feedback 3.1: Implementação dos Mecanismos
- **Origem:** Professor/Avaliação
- **Nota:** 7.5
- **Descrição:** "Faltou indicar as táticas e os componentes da solução... A implementação deve ser dos componentes não funcionais indicados nas táticas. Não exatamente do modelo de Markov."
- **Ação Corretiva:** Foco ajustado para componentes arquiteturais (Distributor, Services, Logs Imutáveis) em vez de apenas modelos matemáticos.
- **Status:** Concluído

### Feedback 3.2: Revisão do Modelo de Simulação
- **Origem:** Professor/Avaliação
- **Nota:** 8
- **Descrição:** "O que deve ser aprimorado? As finalidades da simulação... Simular os limites/saturação..."
- **Ação Corretiva:** Reforçada análise de limites em `arquitetura_final.md` (Seção 6.2) mostrando comportamento até 150% de carga.
- **Status:** Concluído

---

## Sprint 4 e 5

### Feedback 4.1: Testes Não Funcionais
- **Origem:** Professor/Avaliação
- **Nota:** 8
- **Descrição:** "Há scripts automatizados... porém a cobertura de carga/segurança é parcial e não há análise de falhas."
- **Ação Corretiva:** Expandidos apêndices de testes em `Projeto.md` (Seção 14.3) com scripts PowerShell detalhados para RNF01 e RNF02.
- **Status:** Concluído

### Feedback 5.1: Orçamento
- **Origem:** Professor/Avaliação
- **Nota:** 9.5
- **Descrição:** "Orçamento maduro e bem justificado... Para melhorar, bastaria resumir algumas seções."
- **Ação Corretiva:** Criado documento separado `PlanejamentoFinanceiro.md` para detalhamento, mantendo apenas referência sumarizada em `Projeto.md`.
- **Status:** Concluído
