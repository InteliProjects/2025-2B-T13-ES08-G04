# Orçamento Financeiro do Projeto

Este documento abrange o orçamento financeiro em relação à fase inicial do projeto — **proposição e validação de arquitetura de sistema** para o PMO do Metrô-SP. O foco é o desenvolvimento de artefatos de arquitetura e simulações de Requisitos Não Funcionais (RNFs), sem desenvolvimento funcional, neste caso.

---

## 1. Componentes e Tecnologias Utilizadas

A escolha dos componentes arquiteturais e ferramentas foi conduzida com base nos Requisitos Não Funcionais priorizados (RNF01 - Confidencialidade, RNF02 - Rastreabilidade, RNF04 - Performance e Escalabilidade), e na capacidade do sistema de escalar, garantir rastreabilidade, segurança e suporte a futuras integrações (como Copilot e SharePoint).

### 1.1 Componentes Arquiteturais (TO-BE)

| Componente         | Função                                                    | Justificativa de Escolha                           |
|--------------------|------------------------------------------------------------|----------------------------------------------------|
| Distributor        | Roteamento inteligente das requisições                     | Elimina gargalos de decisão no início do pipeline |
| ConsultaService    | Serviço dedicado à leitura de dados                        | Permite paralelismo e desacoplamento               |
| AtualizacaoService | Serviço focado em escrita e atualizações                   | Garante consistência e integridade das alterações |
| Cluster Idle       | Capacidade ociosa para amortecer picos de carga            | Sustentação de cargas em horário de pico          |

**Princípios aplicados:** separação de responsabilidades, desacoplamento de fluxos, paralelização, integridade de dados e rastreabilidade via logs centralizados.

**Justificativa das escolhas dos componentes:**
Cada componente arquitetural foi selecionado para garantir que o sistema atenda aos requisitos não funcionais priorizados. O Distributor elimina gargalos ao distribuir requisições de forma inteligente, enquanto a separação entre ConsultaService e AtualizacaoService permite que operações de leitura e escrita sejam otimizadas e escaladas independentemente, aumentando a performance e a integridade dos dados. O Cluster Idle foi incluído para garantir resiliência em momentos de pico, evitando degradação do serviço. Essas escolhas refletem práticas modernas de arquitetura, como desacoplamento, paralelização e foco em rastreabilidade.

### 1.2 Tecnologias e Ferramentas de Apoio

| Ferramenta / Plataforma        | Aplicação                                         | Justificativa de Escolha                              |
|-------------------------------|---------------------------------------------------|-------------------------------------------------------|
| **Python** (com bibliotecas científicas) | Modelagem de Cadeias de Markov, testes RNFs       | Flexibilidade, ampla comunidade e poder analítico     |
| **JMT** (Java Modeling Tools) | Simulação de desempenho e escalabilidade via redes de filas | Padrão acadêmico e gratuito                          |
| **Google Colab Pro**          | Execução de simulações em nuvem com GPU            | Acessibilidade e desempenho com baixo custo           |
| **GitHub Pro (privado)**      | Versionamento de artefatos técnicos e simulações   | Rastreabilidade e colaboração segura                  |
| **PyCharm Pro**               | IDE profissional para projeto Python               | Otimização de produtividade e suporte técnico         |
| **AWS EC2 + S3 + CloudWatch** | Infraestrutura leve para execução e logging        | Reflete ambiente real de operação em produção         |

**Resumo:** a combinação de ferramentas pagas e open-source proporciona equilíbrio entre performance, custo e controle técnico. Toda simulação de RNFs (como confidencialidade ≥ 99% ou tempo de resposta < 2s) foi baseada nessas ferramentas.

**Justificativa das escolhas de tecnologias e ferramentas:**
As ferramentas foram escolhidas para garantir flexibilidade, robustez e alinhamento com práticas de mercado. Python, com suas bibliotecas científicas, permite modelagem e simulação avançada, enquanto o JMT é referência acadêmica para simulação de redes de filas. O Google Colab Pro oferece infraestrutura de alto desempenho a baixo custo, facilitando experimentação. GitHub Pro garante rastreabilidade e segurança dos artefatos. PyCharm Pro foi selecionado para maximizar a produtividade da equipe técnica. A infraestrutura AWS simula um ambiente próximo ao real, permitindo que os resultados das simulações sejam mais aderentes ao contexto de produção.

---

## 2. Custo de Implementação e Estimativas

### 2.1 Equipe Técnica

| Cargo                                 | Período   | Salário Mensal | Total (R$)   |
|--------------------------------------|-----------|----------------|--------------|
| Arquiteto de Software Sênior         | 2,5 meses | R$ 17.000      | R$ 42.500    |
| Engenheiro de Dados Pleno            | 2,5 meses | R$ 12.000      | R$ 30.000    |
| Analista de Requisitos / PO          | 2,5 meses | R$ 7.500       | R$ 18.750    |
| Especialista DevOps (infra leve)     | 2,5 meses | R$ 10.000      | R$ 25.000    |
| Gestor de Projetos                   | 2,5 meses | R$ 5.000       | R$ 12.500    |
| **Total Equipe**                     |           |                | **R$ 128.750** |

### 2.2 Licenças e Ferramentas

**Justificativa da composição da equipe:**
Os cargos e salários foram definidos para cobrir todas as competências essenciais à fase de arquitetura e simulação. O Arquiteto de Software lidera as decisões técnicas, enquanto o Engenheiro de Dados garante a modelagem e análise quantitativa. O Analista de Requisitos/PO assegura o alinhamento com as necessidades do negócio. O Especialista DevOps prepara e mantém a infraestrutura de simulação, e o Gestor de Projetos coordena entregas e comunicação. A duração de 2,5 meses reflete o escopo restrito à proposição e validação arquitetural, sem desenvolvimento funcional.

| Item                        | Qtde | Valor Mensal | Total (2,5 meses) |
|-----------------------------|------|--------------|-------------------|
| PyCharm Pro                 | 1    | R$ 110,00    | R$ 275,00         |
| GitHub Pro (privado)        | 4    | R$ 115,50    | R$ 288,75         |
| Google Colab Pro            | 1    | R$ 109,90    | R$ 274,75         |
| Simuladores JMT / Python    | —    | Open-source  | R$ 0,00           |
| **Total Ferramentas**       |      |              | **R$ 838,50**     |

### 2.3 Infraestrutura Técnica (Simulação e Logging)

**Justificativa das licenças e ferramentas:**
Foram priorizadas ferramentas que maximizam produtividade e segurança, com o menor custo possível. PyCharm Pro e Google Colab Pro são essenciais para desenvolvimento e simulação eficiente. O uso de GitHub Pro privado garante confidencialidade e rastreabilidade dos artefatos. Simuladores JMT e Python são open-source, reduzindo custos sem comprometer a qualidade técnica.

| Recurso                                      | Mensal | Total (2,5 meses) |
|----------------------------------------------|--------|-------------------|
| AWS EC2 (2 instâncias médio porte)            | R$ 800 | R$ 2.000          |
| S3 Armazenamento (1 TB)                       | R$ 150 | R$ 375            |
| CloudWatch Logging (10.000 requisições/mês)   | R$ 300 | R$ 750            |
| **Total Infraestrutura**                      |        | **R$ 3.125,00**   |

### 2.4 Despesas Operacionais (coordenação e garantia de entrega)

**Justificativa da infraestrutura técnica:**
Optou-se por uma infraestrutura enxuta, porém realista, baseada em serviços AWS. EC2 permite simulações de carga e performance em ambiente controlado, S3 oferece armazenamento seguro e escalável para logs e resultados, e CloudWatch centraliza o monitoramento e logging, facilitando a rastreabilidade e análise posterior. Os valores refletem o uso temporário e controlado, adequado à fase de simulação.

| Item                                | Mensal  | Total (2,5 meses) |
|-------------------------------------|---------|-------------------|
| Gestão e reuniões técnicas          | R$ 5.000| R$ 12.500         |
| **Total Operacional**               |         | **R$ 12.500,00**  |

### 2.5 Subtotal e Carga Tributária

**Justificativa das despesas operacionais:**
O valor destinado à gestão e reuniões técnicas cobre a necessidade de coordenação entre as diferentes frentes do projeto, garantindo alinhamento, controle de riscos e qualidade das entregas. A presença de um gestor dedicado e a realização de reuniões frequentes são fundamentais para o sucesso da fase de arquitetura.

| Categoria               | Valor (R$)         |
|-------------------------|--------------------|
| Equipe                  | R$ 128.750,00      |
| Ferramentas             | R$ 838,50          |
| Infraestrutura          | R$ 3.125,00        |
| Operações               | R$ 12.500,00       |
| **Subtotal**            | **R$ 145.213,50**  |
| Lucro (20%)             | R$ 29.042,70       |
| Subtotal + Lucro        | R$ 174.256,20      |
| Impostos (12%)          | R$ 20.910,74       |
| **Total MVP**           | **R$ 195.166,94**  |


### 2.6 Manutenção Anual Pós-MVP

| Item                               | Valor Anual (R$) |
|------------------------------------|------------------|
| Suporte Técnico (20h/mês)          | R$ 30.000        |
| Licenças e Ferramentas             | R$ 8.182,80      |
| Infraestrutura AWS (EC2, S3, Logs) | R$ 15.000        |
| Gestão e Documentação Técnica      | R$ 6.000         |
| **Total Manutenção Anual**         | **R$ 59.183,80** |


### 2.7 Conclusão Orçamentária

**Justificativa do orçamento consolidado:**
O orçamento apresentado cobre todas as etapas essenciais para a entrega de uma arquitetura robusta, validada quantitativamente e documentada para stakeholders. A composição dos custos reflete a preocupação com qualidade técnica, rastreabilidade, segurança e preparação para futuras expansões (como integração com Azure e Copilot). O investimento contempla não apenas a entrega inicial (MVP), mas também a sustentabilidade do sistema por meio de manutenção anual, garantindo suporte, atualização de ferramentas e infraestrutura adequada. Todas as escolhas foram fundamentadas em critérios técnicos, custo-benefício e alinhamento com os objetivos estratégicos do projeto.

- **Total Fase MVP:** R$ 195.166,94
- **Total com 1 ano de manutenção:** **R$ 254.290,74**

Este orçamento cobre a concepção da arquitetura, sua validação com simulações quantitativas, documentação para stakeholders e preparação para fases futuras como deploy funcional, integração com Azure e uso de Copilot. Representa um investimento técnico estratégico e fundamentado.

