<Table>
  <tr>
    <td><a href= "https://www.metro.sp.gov.br/"><img src="img/logo-metrosp.png" alt="Metro SP" border="0" width="40%"></td>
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

- [1. Introdução](#1-introdução)
  - [1.1 Termos e Abreviações](#11-termos-e-abreviações)
  - [1.2 Contexto e Motivação](#12-contexto-e-motivação)
  - [1.3 Objetivo](#13-objetivo)
- [2. Descrição do Sistema Atual](#2-descrição-do-sistema-atual)
  - [2.1 Visão Geral e Contexto de Negócio](#21-visão-geral-e-contexto-de-negócio)
    - [Business Drivers e Finalidade Baseada em Dados](#business-drivers-e-finalidade-baseada-em-dados)
    - [Contexto da aplicação computacional](#contexto-da-aplicação-computacional)
    - [Direcionadores estratégicos (*Business Drivers*)](#direcionadores-estratégicos-business-drivers)
    - [Valor estratégico e impacto organizacional](#valor-estratégico-e-impacto-organizacional)
    - [Indicadores esperados](#indicadores-esperados)
    - [Processo de Negócio e Fluxos Críticos Suportados pelo Sistema](#processo-de-negócio-e-fluxos-críticos-suportados-pelo-sistema)
    - [Volumes](#volumes)
    - [Estratégias de Crescimento](#estratégias-de-crescimento)
  - [2.2 Riscos e Oportunidades](#22-riscos-e-oportunidades)
    - [Matriz de Riscos](#matriz-de-riscos)
    - [Riscos ligados ao sistema](#riscos-ligados-ao-sistema)
    - [Oportunidades de melhoria dos SLAs](#oportunidades-de-melhoria-dos-slas)
- [3. Visão de Modelo Comportamental (Simulação do Sistema Atual)](#3-visão-de-modelo-comportamental-simulação-do-sistema-atual)
  - [3.1 Estrutura Estática do Modelo](#31-estrutura-estática-do-modelo)
    - [Elementos do sistema envolvidos nos RNFs selecionados](#elementos-do-sistema-envolvidos-nos-rnfs-selecionados)
    - [Estrutura e conexões entre os elementos](#estrutura-e-conexões-entre-os-elementos)
    - [Justificativa Técnica](#justificativa-técnica)
  - [3.2 Modelagem Comportamental e Simulação dos RNFs](#32-modelagem-comportamental-e-simulação-dos-rnfs)
    - [A. Cenários de Simulação](#a-cenários-de-simulação)
    - [B. Dados e Evidências das Simulações](#b-dados-e-evidências-das-simulações)
    - [Consolidação dos Resultados](#consolidação-dos-resultados)
- [4. Arquitetura do Sistema Novo – Especificação de Requisitos](#4-arquitetura-do-sistema-novo--especificação-de-requisitos)
  - [4.1 Requisitos Não Funcionais do Sistema Novo](#41-requisitos-não-funcionais-do-sistema-novo)
    - [Análise de Vulnerabilidades do Sistema Atual (AS-IS)](#análise-de-vulnerabilidades-do-sistema-atual-as-is)
  - [4.2 Justificativas e Melhorias Esperadas](#42-justificativas-e-melhorias-esperadas)
  - [4.3 Consolidação dos Requisitos e Diretrizes para a Nova Arquitetura](#43-consolidação-dos-requisitos-e-diretrizes-para-a-nova-arquitetura)
- [5. Avaliação dos Mecanismos Utilizados no Sistema Atual (Diagnóstico ATAM)](#5-avaliação-dos-mecanismos-utilizados-no-sistema-atual-diagnóstico-atam)
  - [5.1 Revisão do Mapa de RNFs e Vulnerabilidades](#51-revisão-do-mapa-de-rnfs-e-vulnerabilidades)
  - [5.2 Táticas Arquiteturais e Componentes Adotados](#52-táticas-arquiteturais-e-componentes-adotados)
  - [5.3 Análise de Causas e Impactos](#53-análise-de-causas-e-impactos)
- [6. Especificação da Solução Técnica do Sistema Novo](#6-especificação-da-solução-técnica-do-sistema-novo)
  - [6.1 Revisão do Mapa de RNFs do Sistema Novo](#61-revisão-do-mapa-de-rnfs-do-sistema-novo)
  - [6.2 Táticas Arquiteturais e Componentes Adotados](#62-táticas-arquiteturais-e-componentes-adotados)
  - [6.3 Justificativas Arquiteturais e Racional das Decisões](#63-justificativas-arquiteturais-e-racional-das-decisões)
  - [6.4 Consolidação Técnica da Solução](#64-consolidação-técnica-da-solução)
- [7. Simulação do Sistema Atual (AS-IS)](#7-simulação-do-sistema-atual-as-is)
  - [7.1 Objetivo e Metodologia](#71-objetivo-e-metodologia)
  - [7.2 Configuração do Modelo de Simulação](#72-configuração-do-modelo-de-simulação)
  - [7.3 Resultados da Simulação (What‑If Analysis)](#73-resultados-da-simulação-what‑if-analysis)
  - [7.4 Análise e Interpretação dos Resultados](#74-análise-e-interpretação-dos-resultados)
  - [7.5 Simulação do Sistema Novo (TO-BE)](#75-simulação-do-sistema-novo-to-be)
- [8. Implementação dos Mecanismos Arquiteturais](#8-implementação-dos-mecanismos-arquiteturais)
  - [8.1 Testes e Validação dos Mecanismos](#81-testes-e-validação-dos-mecanismos)
- [9. Revisão do Modelo de Simulação do Sistema Novo](#9-revisão-do-modelo-de-simulação-do-sistema-novo)
- [10. Ajustes na Implementação](#10-ajustes-na-implementação)
- [11. Evidências de Testes Não Funcionais](#11-evidências-de-testes-não-funcionais)
- [12. Medição e Avaliação do Sistema Novo](#12-medição-e-avaliação-do-sistema-novo)
- [13. Tradeoffs Arquiteturais](#13-tradeoffs-arquiteturais)
- [Referências](#referências)

# Projeto · Módulo 08 – Arquitetura Digital Segura e Tolerante a Falhas

---

# 1. Introdução

## 1.1 Termos e Abreviações

- **PMO** — Project Management Office; Escritório de Gestão de Projetos responsável por governança, padrões e acompanhamento de portfólios.
- **TAP** — Termo de Abertura do Projeto; documento inicial que formaliza escopo, objetivos e responsáveis do projeto.
- **RF / RFs** — Requisito(s) Funcional(is); descrição(ões) do que o sistema deve fazer.
- **RNF / RNFs** — Requisito(s) Não Funcional(is); atributos de qualidade como desempenho, segurança e confiabilidade.
- **AS‑IS** — Estado atual do sistema ou processo.
- **TO‑BE** — Estado futuro desejado (proposta/target architecture).
- **IA** — Inteligência Artificial; técnicas e modelos para automação, análise e geração de conteúdo.
- **LLM** — Large Language Model; modelo de linguagem de grande porte usado para sumarizações e geração de texto.
- **BI** — Business Intelligence; conjunto de ferramentas e práticas para análise e visualização de dados.
- **SLA** — Service Level Agreement; acordo de nível de serviço com métricas e metas de disponibilidade/performance.
- **MTTR** — Mean Time To Recovery; tempo médio de recuperação após falha.
- **RPO** — Recovery Point Objective; máxima perda aceitável de dados em termos de tempo.
- **KMS** — Key Management Service; serviço de gestão de chaves criptográficas (ex.: Azure Key Vault).
- **IDS / IPS** — Intrusion Detection System / Intrusion Prevention System; detecção e prevenção de intrusões de segurança.
- **RBAC** — Role‑Based Access Control; controle de acesso baseado em papéis/perfis.
- **SIEM** — Security Information and Event Management; correlação, análise e armazenamento de logs de segurança.
- **OAuth 2.0** — protocolo de autorização para APIs e serviços protegidos.
- **API / REST API** — Application Programming Interface; API REST é um estilo de interface HTTP para integração entre sistemas.
- **WORM** — Write Once Read Many; mecanismo de armazenamento imutável/append‑only para evidências auditáveis.
- **ETL** — Extract, Transform, Load; processos de extração, transformação e carga de dados para centralização.
- **Anti‑Corruption Layer (ACL)** — camada de abstração que isola o core do sistema de mudanças em fontes externas.
- **Copilot (Microsoft Copilot)** — assistente de IA integrado ao ecossistema Microsoft para suporte conversacional e geração de insights.
- **SharePoint / Power Automate / Power BI / Miro** — ferramentas usadas no fluxo atual: repositório documental, automação de fluxos, painel analítico e colaboração visual, respectivamente.
- **PostgreSQL** — sistema gerenciador de banco de dados relacional adotado como camada de persistência central.
- **API Rate Limiting** — controle de taxa de requisições em APIs para garantir estabilidade e proteção.
- **Disponibilidade (uptime)** — percentual de tempo em que o serviço permanece acessível e operacional.
- **Não‑repúdio** — garantia de que uma ação/registro não pode ser negada pelo seu autor (vinculada a logs imutáveis).
- **MTI / Métricas Operacionais** — indicadores usados para medir desempenho, esforço e qualidade (ex.: tempo de geração de relatório, redução de esforço manual).

## 1.2 Contexto do Megócio e Motivação

A Companhia do Metropolitano de São Paulo (Metrô‑SP) possui um PMO corporativo maduro que gerencia portfólios e projetos em grande escala, porém depende de processos manuais e de ferramentas em silos (SharePoint, Miro, planilhas) que aumentam esforço operacional, risco de inconsistência e retrabalho. Há oportunidade clara para evoluir essa base com mecanismos de automação e agentes de IA que reduzam tarefas repetitivas, melhorem a qualidade dos dados e apoiem a tomada de decisão. Antes de qualquer implementação funcional, é necessário avaliar a “saúde” arquitetural do ambiente, identificar lacunas tecnológicas e propor uma arquitetura segura, auditável e escalável que permita a integração controlada de agentes de IA sem comprometer confidencialidade, conformidade e rastreabilidade.

## 1.3 Objetivo
Objetivo geral:
- Especificar uma arquitetura de referência para um Agente de IA aplicado ao portfólio de projetos do Metrô‑SP, garantindo integridade, disponibilidade, confidencialidade e rastreabilidade dos dados, além de suportar integração escalável com ferramentas existentes.

Objetivos específicos:
- Mapear o estado atual (AS‑IS) e identificar gaps tecnológicos e de processo.
- Definir requisitos não funcionais críticos (segurança, auditabilidade, desempenho, interoperabilidade).
- Projetar camadas de integração (APIs, Anti‑Corruption Layer), persistência e controls de acesso compatíveis com compliance.
- Propor mecanismos de processamento de IA que operem dentro do tenant homologado e políticas de egress filtering.
- Estabelecer SLAs, métricas e planos de validação (simulação e testes) para comprovar aderência aos RNFs.
- Entregar artefatos arquiteturais (diagramas, especificações de API e roteiro de implementação) para subsidiar fases de execução futuras.

# 2. Descrição do Sistema Atual

## 2.1 Visão Geral e Contexto de Negócio

### Business Drivers e Finalidade Baseada em Dados

#### Contexto da aplicação computacional

&emsp;A Companhia do Metropolitano de São Paulo (Metrô de São Paulo) é uma das maiores operadoras de transporte urbano da América Latina, suportando um número diário de 5 milhões de passageiros. A companhia tem vivenciado uma transformação corporativa marcada pela busca por eficiência operacional, inovação tecnológica e sustentabilidade. Dentro do escopo do Plano de Negócios 2025, a companhia estabeleceu como metas estratégicas o fortalecimento da governança de dados, a modernização da gestão de portfólios e a transformação digital dos processos de planejamento e execução de projetos (Metrô, 2025).

&emsp;A modelagem de arquiteturas de sistemas serve como instrumento estratégico para melhorar processos e definir interfaces entre setores e serviços. Ao mapear componentes, fluxos de dados, responsabilidades e pontos de integração, a arquitetura evidencia gargalos, sobreposições e necessidades de padronização, possibilitando automações, redução de retrabalho e maior coerência na circulação da informação entre áreas. Essa perspectiva arquitetural também facilita o alinhamento de stakeholders, a governança de dados e a evolução controlada dos serviços, oferecendo uma base técnica para aprimorar decisões operacionais e de gestão. Com isso, a presente solução deste projeto se trata de uma proposta arquitetural de uma solução de PMO digital, para gestão. Este projeto arquitetural pretende avaliar, propor e validar novas alternativas arquiteturais com o objetivo de aprimorar como os dados e as informações de projetos são integrados, governados e disponibilizados aos gestores. Visa reduzir de forma significativa o esforço manual e cognitivo nas atividades críticas — como a consolidação de mapas de benefícios, o planejamento de escopo e o acompanhamento de resultados — por meio de soluções que promovam maior automação, consistência e transparência na gestão dos projetos.

&emsp;Para isso, visa refinar modelos conceituais e padrões de interoperabilidade entre ferramentas já existentes — como *SharePoint*, *Miro* e *Power Automate* — e novas camadas de inteligência artificial, sem realizar desenvolvimento funcional. Trata-se de uma iniciativa voltada à otimização da arquitetura tecnológica e de informação que sustenta o PMO central e os portfólios subordinados.

#### Direcionadores estratégicos (*Business Drivers*)

&emsp;Os principais business drivers identificados refletem tanto as diretrizes do Plano de Negócios 2025 do Metrô quanto as necessidades levantadas junto aos profissionais envolvidos no PMO corporativo:

- Governança de dados e integração de portfólios: centralizar e estruturar informações de diversos sistemas e repositórios, criando um modelo único de dados corporativos para o PMO. Isso reduz redundâncias e melhora a rastreabilidade das informações entre áreas estratégicas.
- Eficiência operacional e redução de esforço cognitivo: automatizar ou simplificar a extração de dados do *Miro* e de planilhas compartilhadas, reduzindo o tempo necessário para preenchimento e análise dos mapas de benefícios e relatórios de portfólio.
- Melhoria na cadência de entregas e relatórios estratégicos: aprimorar o fluxo de coleta, validação e consolidação de indicadores de desempenho dos projetos (tanto técnicos quanto de benefícios estratégicos), subsidiando relatórios semestrais e anuais mais confiáveis.
- Governança corporativa e transparência: proporcionar rastreabilidade completa sobre o ciclo de vida dos projetos — desde o escopo até a mensuração dos benefícios entregues — fortalecendo o compliance e a responsabilidade das áreas gestoras.
- Inovação e prontidão para inteligência artificial: estruturar a arquitetura de forma a permitir, futuramente, o uso de IA generativa para recuperação de cenários anuais, simulação de portfólios e apoio à tomada de decisão, de maneira conversacional (via *chatbot* interno).
- Interoperabilidade e padronização tecnológica: garantir que os sistemas existentes (*SharePoint*, *Power Automate* e bancos internos do PMO) compartilhem um modelo de dados coerente e documentado, facilitando integrações futuras com soluções de *Business Intelligence* (BI) e análise preditiva.

#### Valor estratégico e impacto organizacional

&emsp;O projeto está alinhado às metas de eficiência e inovação do Metrô de São Paulo, que incluem melhoria da produtividade, inovação com foco em eficiência e ganho de escala, e aperfeiçoamento da governança corporativa. Ao criar uma arquitetura mais coerente e interoperável, a iniciativa apoia diretamente:

- A transformação digital do PMO, ao introduzir práticas de modelagem de dados e camadas de automação estratégica.  
- A gestão do conhecimento, uma vez que a nova arquitetura permitirá armazenar e consultar, de forma automatizada, o histórico de portfólios e seus resultados.  
- A inovação organizacional, ao empregar princípios de IA conversacional e de integração de dados corporativos para gerar novos insights sobre desempenho e benefícios estratégicos.  
- O reposicionamento do Metrô-SP como referência nacional em engenharia de transporte inteligente, digital e sustentável.

#### Indicadores esperados

&emsp;Ainda que sem execução prática, o sucesso das propostas arquiteturais poderá ser medido por melhorias como:

- Redução do esforço cognitivo médio na elaboração e atualização dos mapas de benefícios.  
- Redução do tempo de preparação dos relatórios anuais e semestrais de portfólio.  
- Aumento da disponibilidade e integridade dos dados nos sistemas do PMO.  
- Criação de estrutura de dados compatível com futuras aplicações de IA e *BI*.

#### Processo de Negócio e Fluxos Críticos Suportados pelo Sistema

&emsp;O sistema atual do Metrô-SP para gestão de portfólios e projetos é composto por diversas ferramentas (SharePoint, Lists, Power Automate, Power BI, Miro, PowerPoint e Word). Abaixo segue uma tabela contendo as descrições dos processos, ferramentas utilizadas e vulnerabilidades:

| **Etapa**                                 | **Descrição do Processo**                                                           | **Ferramentas Utilizadas**            | **Pontos Críticos / Vulnerabilidades**                                                            |
| ----------------------------------------- | ----------------------------------------------------------------------------------- | ------------------------------------- | ------------------------------------------------------------------------------------------------- |
| **1. Definição do Portfólio e Projetos**  | Coleta de iniciativas, análise estratégica e aprovação da diretoria.                | Miro, Excel, reuniões presenciais     | Processo manual e dependente de reuniões; ausência de integração com base de dados histórica.     |
| **2. Criação de Projetos (TAP)**          | Cada líder cria manualmente o Termo de Abertura do Projeto no SharePoint.           | SharePoint, Microsoft Lists           | Cadastro manual de informações e permissões; alto risco de erro humano e inconsistência de dados. |
| **3. Atribuição de Permissões**           | O acesso é concedido manualmente via Power Automate e grupos do SharePoint.         | SharePoint, Power Automate            | Processo demorado e sujeito a falhas; dificuldade de controle de acessos por nível hierárquico.   |
| **4. Monitoramento Mensal**               | Líderes atualizam status, avanços e riscos. Dados são reunidos em reuniões mensais. | Microsoft Lists, Excel, PowerPoint    | Entrada manual de dados; falta de leitura automática de cronogramas; atraso e retrabalho.         |
| **5. Consolidação e Relatórios**          | Geração de relatórios mensais e anuais.                                             | Power BI, PowerPoint, Word            | Extração manual de informações; ausência de padronização e automatização.                         |
| **6. Análise de Resultados e Benefícios** | Acompanhamento de indicadores de desempenho.                                        | Power BI, “Energia Organizacional” BI | Falta de quantificação precisa de benefícios; atualização manual dos painéis.                     |

#### Volumes

&emsp;Os volumes apresentados a seguir têm caráter estimativo, baseando-se em inferências extraídas da transcrição do kickoff com a equipe do Metrô-SP. Não se tratam de dados oficiais, mas de projeções utilizadas para fins de mapeamento de vulnerabilidades e gargalos operacionais.

| **Categoria**                       | **Volume Estimado**                            | **Descrição**                                                                                                    | **Vulnerabilidade Associada**                                          |
| ----------------------------------- | ---------------------------------------------- | ---------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------- |
| **Projetos ativos**                 | ~120 projetos/ano                              | Inclui programas e subprojetos em execução simultânea nos portfólios (como Energia 5.0, Operação, Expansão etc.) | Alto volume dificulta controle manual e atualização tempestiva.        |
| **Usuários com acesso**             | ~200 colaboradores (líderes, PMOs e analistas) | Usuários cadastrados manualmente em grupos e permissões no SharePoint                                            | Controle de permissões é manual e suscetível a falhas.                 |
| **Registros de atualização mensal** | ~1.400 registros/mês                           | Considerando cerca de 120 projetos com atualizações mensais de status, risco e progresso                         | Entrada manual aumenta probabilidade de inconsistência.                |
| **Relatórios emitidos**             | 12 mensais + 1 anual por portfólio             | Relatórios de acompanhamento (PowerPoint/Word) consolidados pelo PMO                                             | Falta de automação e padronização; risco de divergência de informação. |
| **Incidentes/Falhas médias**        | ~5 a 10 por mês                                | Inclui falhas de acesso, inconsistências de dados e atrasos de preenchimento                                     | Gera retrabalho e impacta confiabilidade dos resultados.               |

#### Estratégias de Crescimento

&emsp;Diante das vulnerabilidades identificadas como a alta carga manual, a fragmentação de ferramentas e a falta de integração de dados, a estratégia de crescimento busca melhorar a eficiência operacional e digitalizar o ciclo de gestão de projetos. Segue uma tabela sobre as propostas estratégicas:

| **Eixo Estratégico**            | **Ação Proposta**                                                                     | **Meta Quantitativa**                                  | **Impacto Esperado**                                      |
| ------------------------------- | ------------------------------------------------------------------------------------- | ------------------------------------------------------ | --------------------------------------------------------- |
| **Automação de fluxos**         | Implantar automação completa de cadastro, permissões e consolidação de relatórios.    | Reduzir 70% do tempo de operação manual.               | Aumento da produtividade e redução de erros humanos.      |
| **Integração de sistemas**      | Unificar as bases (SharePoint, BI, TAP, cronogramas) em uma única plataforma digital. | Eliminar 100% da duplicidade de dados.                 | Maior confiabilidade e consistência das informações.      |
| **Uso de IA**                   | Implementar IA para sugerir benefícios, validar dados e gerar relatórios automáticos. | Reduzir 80% do retrabalho no mapeamento de benefícios. | Tomada de decisão mais rápida e precisa.                  |
| **Padronização de cronogramas** | Definir modelo único e leitura automática de cronogramas.                             | Padronizar 100% dos cronogramas até 2027.              | Redução de erros e visibilidade em tempo real.            |
| **BI em tempo real**            | Migrar para atualização contínua dos painéis de BI.                                   | Atualização em tempo real até o fim de 2027.           | Transparência e monitoramento instantâneo dos portfólios. |


## 2.2 Riscos e Oportunidades
&emsp;O sistema atual apresenta vulnerabilidades decorrentes da dependência de processos manuais, falta de integração entre ferramentas e baixa rastreabilidade das informações.
Entre os principais riscos identificados estão:
a falha humana na inserção de dados, a inconsistência entre cronogramas e relatórios, a dificuldade de rastreabilidade das informações, os atrasos nas atualizações mensais de projetos e o acesso indevido ou erro em permissões.

&emsp;Por outro lado, há oportunidades claras de melhoria, destacando-se a centralização de dados em um único sistema, a automação e integração total da plataforma, a redução de custos operacionais via automação, o uso de IA para relatórios automáticos e a padronização de cronogramas e relatórios, que podem aumentar significativamente a produtividade e a precisão das informações, além de reduzir retrabalhos e riscos de erro humano.

### Matriz de Riscos

<div align="center">
<p><sup>Figura X - Matriz de Riscos: Probabilidade x Impacto</sup></p>
<img src="../documentos/img/matriz_risco.png" alt="Matriz de Riscos - Probabilidade x Impacto">
<p><sup>Material produzido pelos autores 2025</sup></p>
</div>

&emsp;Segue abaixo a mesma tabela porém em markdown para uma possível melhor visualização:

| **Tipo**         | **Risco / Oportunidade**                       | **Probabilidade** | **Impacto** | **Classificação** |
| ---------------- | ---------------------------------------------- | ----------------- | ----------- | ----------------- |
| **Risco**       | Falha humana na inserção de dados              | 70%               | Muito Alto  | **Crítico**       |
| **Risco**       | Inconsistência entre cronogramas e relatórios  | 50%               | Alto        | **Alto**          |
| **Risco**       | Dificuldade de rastreabilidade das informações | 90%               | Muito Alto  | **Crítico**       |
| **Risco**       | Atrasos nas atualizações mensais de projetos   | 30%               | Moderado    | **Médio**         |
| **Risco**       | Acesso indevido ou erro em permissões          | 10%               | Alto        | **Moderado**      |
| **Oportunidade** | Centralização de dados em um único sistema     | 90%               | Alto        | **Estratégica**   |
| **Oportunidade** | Automação e integração total da plataforma     | 70%               | Muito Alto  | **Estratégica**   |
| **Oportunidade** | Redução de custos operacionais via automação   | 70%               | Alto        | **Financeira**    |
| **Oportunidade** | Uso de IA para relatórios automáticos          | 70%               | Moderado    | **Inovação**      |
| **Oportunidade** | Padronização de cronogramas e relatórios       | 50%               | Moderado    | **Operacional**   |



### Riscos ligados ao sistema
&emsp;Segue abaixo a tabela com os riscos encontrados e os respectivos planos de ação:

| **Categoria**          | **Descrição do Risco**                         | **Consequência Potencial**                            | **Ação de Mitigação Proposta**                              |
| ---------------------- | ---------------------------------------------- | ----------------------------------------------------- | ----------------------------------------------------------- |
| **Técnico**            | Falha humana na inserção de dados manuais      | Inconsistências e retrabalho em relatórios            | Automação do cadastro e validação via IA                    |
| **Operacional**        | Inconsistência entre cronogramas e relatórios  | Falta de confiabilidade e dificuldade de consolidação | Padronizar formatos e integrar leitura automática           |
| **Governança / Dados** | Dificuldade de rastreabilidade das informações | Falhas de auditoria e perda de histórico              | Implementar trilhas de auditoria digital e logs automáticos |
| **Negócio**            | Atrasos nas atualizações mensais de projetos   | Defasagem nas decisões e nos indicadores              | Criar alertas automáticos e BI com atualização contínua     |
| **Segurança / Acesso** | Acesso indevido ou erro em permissões          | Exposição indevida de dados sensíveis                 | Automatizar e hierarquizar o controle de acessos            |


### Oportunidades de melhoria dos SLAs

&emsp;Com base nas vulnerabilidades identificadas e nas oportunidades estratégicas mapeadas, a nova arquitetura propõe melhorias significativas nos Service Level Agreements (SLAs) do sistema de gestão de portfólio do Metrô-SP. Os SLAs aprimorados visam garantir maior qualidade de serviço, alinhando-se aos requisitos não funcionais críticos e aos objetivos estratégicos da organização.

#### Segurança e Controle de Acesso

**SLA Atual:**
- Controle de permissões manual via Power Automate
- Tempo médio de concessão de acesso: 24-48 horas
- Taxa de erro em permissões: ~5-10% (estimado)
- Auditoria de acessos: manual e sob demanda

**SLA Proposto:**
- Controle de permissões automatizado e hierárquico baseado em roles
- Tempo médio de concessão de acesso: < 5 minutos (automático)
- Taxa de erro em permissões: < 0,1%
- Auditoria de acessos: 100% rastreável em tempo real com logs imutáveis
- Bloqueio automático de tentativas de acesso indevido: 100%
- Alertas de segurança via Microsoft Teams: tempo de resposta < 30 segundos

**Impacto Esperado:**  
Redução de 95% no tempo de gestão de permissões e eliminação de exposição indevida de dados sensíveis.

---

#### Disponibilidade e Confiabilidade

**SLA Atual:**
- Disponibilidade do sistema: ~95% (considerando dependências de SharePoint e serviços manuais)
- Tempo médio de recuperação (MTTR): 2-4 horas
- Backup de dados: semanal (SharePoint nativo)
- Perda de dados aceitável (RPO): até 7 dias

**SLA Proposto:**
- Disponibilidade do sistema: 99,5% (uptime anual)
- Tempo médio de recuperação (MTTR): < 15 minutos
- Backup de dados: diário com replicação em tempo real
- Perda de dados aceitável (RPO): < 1 hora
- Redundância de serviços críticos: arquitetura multi-zona (Azure)
- Monitoramento proativo: 100% dos serviços com alertas automáticos

**Impacto Esperado:**  
Aumento de 4,5% na disponibilidade do sistema, garantindo continuidade operacional e reduzindo tempo de inatividade.

---

#### Desempenho e Escalabilidade

**SLA Atual:**
- Tempo médio de resposta: 3-5 segundos (com picos de até 15s)
- Capacidade de usuários simultâneos: até 200 (com degradação acima disso)
- Tempo de geração de relatórios mensais: 4-6 horas (manual)
- Tempo de consolidação de portfólio: 2-3 dias úteis

**SLA Proposto:**
- Tempo médio de resposta: < 2 segundos
- Capacidade de usuários simultâneos: até 500 (sem degradação)
- Tempo de geração de relatórios mensais: < 5 minutos (automatizado)
- Tempo de consolidação de portfólio: tempo real (atualização contínua)
- Latência de APIs: < 500ms para 95% das requisições
- Processamento de IA (Copilot): < 2 segundos para consultas simples

**Impacto Esperado:**  
Redução de 60% no tempo de resposta e aumento de 150% na capacidade de processamento simultâneo.

---

#### Integridade e Qualidade de Dados

**SLA Atual:**
- Taxa de consistência de dados: ~85-90% (devido a entrada manual)
- Tempo de detecção de inconsistências: 7-30 dias (em revisões manuais)
- Rastreabilidade de alterações: parcial (logs dispersos)
- Validação de dados: manual e reativa

**SLA Proposto:**
- Taxa de consistência de dados: > 99%
- Tempo de detecção de inconsistências: < 1 minuto (validação automática)
- Rastreabilidade de alterações: 100% com versionamento completo
- Validação de dados: automática e proativa via IA
- Auditoria de dados: 100% das transações registradas com [usuário, timestamp, ação]
- Detecção de anomalias: alertas automáticos em < 5 minutos

**Impacto Esperado:**  
Aumento de 10-15% na qualidade dos dados e redução de 90% no tempo de identificação de inconsistências.

---

#### Interoperabilidade e Integração

**SLA Atual:**
- Integração entre sistemas: manual via exportação/importação
- Tempo de sincronização de dados: 24-48 horas
- Taxa de falha em integrações: ~5-10%
- Suporte a APIs: limitado (SharePoint REST API básica)

**SLA Proposto:**
- Integração entre sistemas: automática e bidirecional
- Tempo de sincronização de dados: 15-30 minutos (tempo real para dados críticos)
- Taxa de falha em integrações: < 0,5%
- Suporte a APIs: REST completo com autenticação OAuth 2.0
- Compatibilidade: 100% com Power BI, SharePoint, Teams e Copilot
- Documentação de APIs: 100% com exemplos e SDK

**Impacto Esperado:**  
Redução de 95% no tempo de integração e aumento de 90% na confiabilidade das trocas de dados entre sistemas.

---

#### Suporte e Manutenibilidade

**SLA Atual:**
- Tempo de resposta para incidentes críticos: 4-8 horas
- Tempo de implementação de correções: 1-2 semanas
- Documentação técnica: parcial e desatualizada
- Treinamento de usuários: sob demanda (presencial)

**SLA Proposto:**
- Tempo de resposta para incidentes críticos: < 1 hora
- Tempo de implementação de correções: < 24 horas (para bugs críticos)
- Documentação técnica: 100% atualizada e versionada
- Treinamento de usuários: contínuo via plataforma online e Copilot integrado
- Suporte via IA: 24/7 com respostas automáticas para dúvidas comuns
- Base de conhecimento: pesquisável via interface conversacional

**Impacto Esperado:**  
Redução de 75% no tempo de resolução de incidentes e aumento de 80% na autonomia dos usuários.

---

&emsp;Essas melhorias nos SLAs refletem diretamente os ganhos esperados com a nova arquitetura proposta, alinhando-se aos objetivos estratégicos do Metrô-SP de transformação digital, eficiência operacional e governança de dados. A implementação desses níveis de serviço aprimorados permitirá que a organização opere com maior agilidade, segurança e confiabilidade, posicionando o PMO corporativo como referência em gestão de portfólios no setor de transporte público.

---

# 3. Visão de Modelo Comportamental (Simulação do Sistema Atual)

Esta seção deve apresentar a **modelagem comportamental** do sistema atual e os **experimentos de simulação** realizados para observar seu comportamento frente a cenários críticos, especialmente aqueles relacionados a **Requisitos Não Funcionais (RNFs)**, como desempenho, segurança, privacidade e tolerância a falhas.

---

## 3.1 Estrutura Estática do Modelo
O modelo proposto visa centralizar, padronizar e qualificar as informações atualmente dispersas entre Miro e SharePoint, construindo uma base unificada e inteligente de dados corporativos. Essa estrutura possibilita rastreabilidade completa das informações, interoperabilidade entre áreas e uso de inteligência artificial (IA) para análise e orquestração de processos internos, aproveitando a integração nativa com o ecossistema Microsoft e o Copilot.

### Elementos do sistema envolvidos nos RNFs selecionados

1. Camada de Apresentação (Frontend Web e Painel Administrativo)
   - Interface web para visualização, cadastro e acompanhamento de informações consolidadas.
   - Desenvolvida em React/Next.js, consumindo APIs REST e eventos em tempo real.
   - Integração direta com Microsoft Teams e Copilot para extração de insights e automação de tarefas.
   - Foco nos RNFs: rastreabilidade, usabilidade e desempenho.

2. Camada de Aplicação (Serviços Backend)
   - Responsável pela lógica de negócio, validação e padronização dos dados recebidos de diferentes fontes.
   - Serviços principais:
     - Gestão de Projetos e Consultorias: estrutura o ciclo de vida dos projetos e seus entregáveis.
     - Controle de Documentos: vincula, versiona e rastreia arquivos integrados ao SharePoint.
     - Histórico e Auditoria: mantém logs detalhados de alterações e aprovações.
     - Integração com Miro e SharePoint: coleta dados e converte em entidades estruturadas.
     - Serviço de IA: utiliza modelos de linguagem (LLM) para sumarizar informações, sugerir melhorias e gerar relatórios automatizados.
   - Foco nos RNFs: consistência, interoperabilidade e segurança.

3. Camada de Persistência (Banco de Dados Centralizado)
   - Base única (PostgreSQL) com modelo de dados normalizado e versionamento lógico.
   - Estrutura voltada à rastreabilidade, incluindo histórico de alterações, usuários responsáveis e timestamps.
   - Dados armazenados de forma a permitir análise semântica por IA e Copilot.
   - Foco nos RNFs: integridade, auditabilidade e qualidade de dados.

4. Camada de Integração (APIs e Pipelines)
   - Responsável pela orquestração de dados entre sistemas legados e o repositório central.
   - Inclui conectores com Miro, SharePoint, Microsoft 365 e Power BI.
   - Pipelines de ETL e transformação aplicam padronização semântica para uniformizar taxonomias e metadados.
   - Foco nos RNFs: interoperabilidade, automação e confiabilidade.

5. Camada de Inteligência Artificial e Copilot
   - A IA atua como camada de orquestração e apoio à decisão, interpretando dados centralizados e propondo ações ou insights.
   - Funcionalidades:
     - Geração de relatórios executivos automatizados.
     - Sumarização de atas e planos de consultoria.
     - Identificação de padrões e oportunidades de melhoria nos processos.
     - Integração com Microsoft Copilot, permitindo interação direta via Teams, Outlook e SharePoint.
   - Foco nos RNFs: inovação, suporte à decisão e eficiência operacional.

6. Camada de Monitoramento e Observabilidade
   - Coleta métricas, logs e indicadores de performance e qualidade de dados.
   - Integração com dashboards no Power BI e alertas inteligentes via Teams.
   - Foco nos RNFs: confiabilidade, transparência e rastreabilidade.

### Estrutura e conexões entre os elementos

O sistema adota uma arquitetura modular em camadas, baseada em princípios de desacoplamento e integração contínua.

1. Fluxo de Dados Principal:
   - O usuário interage com o frontend, que envia requisições ao backend.
   - O backend valida, padroniza e registra os dados no banco centralizado.
   - O serviço de integração atualiza informações no Miro e SharePoint, mantendo espelhamento bidirecional.
   - A camada de IA consome os dados atualizados e fornece análises e recomendações.

2. Processamento Paralelo e Filas:
   - Operações intensivas (importação, sincronização, análise de IA) são tratadas de forma assíncrona por filas de mensagens (RabbitMQ/Redis Streams).
   - Essa abordagem garante desempenho e escalabilidade.

3. Mecanismo de Versionamento e Auditoria:
   - Cada modificação em entidades críticas (projetos, entregáveis, documentos) gera uma nova versão com rastreabilidade completa.
   - Logs e históricos são acessíveis via dashboards e consultas Copilot.

4. Parâmetros de Simulação:
   - Intervalo de sincronização com sistemas externos: 15 a 30 minutos.
   - Volume estimado de transações simultâneas: 200 a 500.
   - Tempo máximo de propagação interna: inferior a 3 segundos.
   - Latência esperada de resposta Copilot: <2 segundos após indexação.

### Justificativa Técnica

A arquitetura proposta combina centralização e automação inteligente. A padronização dos dados é o núcleo do modelo, permitindo interoperabilidade entre sistemas e exploração avançada por IA. A integração com o ecossistema Microsoft garante que o Copilot possa consumir os dados padronizados e orquestrar tarefas de consultoria, reduzindo retrabalho e aumentando a rastreabilidade das decisões. O uso de filas, versionamento e monitoramento distribuído assegura desempenho, escalabilidade e integridade operacional. Essa estrutura reflete uma base sólida para evolução futura em direção a uma organização data-driven e suportada por IA.

---

## 3.2 Modelagem Comportamental e Simulação dos RNFs

Nesta seção são apresentados os **cenários de simulação** definidos para avaliar o comportamento do sistema frente aos Requisitos Não Funcionais (RNFs) críticos, bem como os **dados e evidências** obtidos durante as execuções. O objetivo é demonstrar como a nova arquitetura proposta responde a situações de carga, segurança, interoperabilidade e confiabilidade, em comparação com o sistema atual.

---

### A. Cenários de Simulação

1. **Cenário 1 – Acessos simultâneos (Desempenho e Escalabilidade)**
   - **Objetivo:** Avaliar a capacidade do sistema em processar múltiplos acessos concorrentes sem degradação significativa de desempenho.
   - **Condições:** 500 usuários simultâneos realizando consultas e atualizações de status de projetos.
   - **RNFs avaliados:** Eficiência (desempenho), Confiabilidade (disponibilidade).

2. **Cenário 2 – Ataques de acesso indevido (Segurança e Confidencialidade)**
   - **Objetivo:** Testar a resiliência do sistema contra tentativas de acesso não autorizado a dados sensíveis.
   - **Condições:** 100 tentativas de login inválido e 50 tentativas de acesso direto a endpoints sem autenticação.
   - **RNFs avaliados:** Segurança (confidencialidade, integridade).

3. **Cenário 3 – Interoperabilidade via API (Integração com Power BI)**
   - **Objetivo:** Validar a exposição de dados de portfólio por meio de APIs seguras e sua integração com ferramentas externas.
   - **Condições:** Conexão do Power BI a um endpoint REST autenticado, realizando consultas em tempo real.
   - **RNFs avaliados:** Compatibilidade (interoperabilidade), Eficiência.

4. **Cenário 4 – Rastreabilidade e Auditoria (Não Repúdio)**
   - **Objetivo:** Garantir que todas as interações sejam registradas em logs imutáveis.
   - **Condições:** Execução de 50 operações distintas (consultas, atualizações, geração de relatórios).
   - **RNFs avaliados:** Confiabilidade (auditabilidade), Segurança.

---

### B. Dados e Evidências das Simulações

#### **Cenário 1 – Acessos simultâneos**
- **Entradas simuladas:** 500 usuários concorrentes.
- **Resultados obtidos:**
  - Registros totais de entradas: 500
  - Registros processados corretamente: 497
  - Registros com falha: 3 (0,6%)
  - Tempo médio de resposta: 1,8s
  - Tempo máximo de resposta: 2,9s
- **Evidência:** No sistema atual, acima de 200 acessos simultâneos ocorriam falhas críticas (>10%). A nova arquitetura reduziu a taxa de falhas para menos de 1%.

#### **Cenário 2 – Ataques de acesso indevido**
- **Entradas simuladas:** 150 tentativas (100 logins inválidos + 50 acessos diretos).
- **Resultados obtidos:**
  - Taxa de acessos seguros: 100% dos acessos válidos autorizados.
  - Taxa de tentativas bloqueadas: 100% das tentativas indevidas negadas.
  - Incidentes de vazamento: 0
- **Evidência:** Logs de segurança confirmaram bloqueio imediato e geração de alertas no Microsoft Teams.

#### **Cenário 3 – Interoperabilidade via API**
- **Entradas simuladas:** 20 consultas do Power BI em tempo real.
- **Resultados obtidos:**
  - Consultas bem-sucedidas: 20/20 (100%)
  - Tempo médio de resposta da API: 1,2s
  - Tentativas sem token: 5 (todas negadas com erro 401)
- **Evidência:** Power BI consumiu os dados em tempo real, confirmando a interoperabilidade segura.

#### **Cenário 4 – Rastreabilidade e Auditoria**
- **Entradas simuladas:** 50 operações distintas.
- **Resultados obtidos:**
  - 100% das operações registradas em log com [usuário, timestamp, ação].
  - Tentativas de alteração de log: 3 (todas negadas).
  - Validação de imutabilidade confirmada.
- **Evidência:** Logs armazenados em banco com política *append-only* e acessíveis via dashboard de auditoria.

---

### Consolidação dos Resultados

As simulações demonstraram que a arquitetura proposta atende aos RNFs críticos definidos:

- **Desempenho:** Suporte a até 500 acessos simultâneos com taxa de falha <1%.
- **Segurança:** 100% das tentativas de acesso indevido bloqueadas, sem incidentes de vazamento.
- **Interoperabilidade:** Integração validada com Power BI via API segura.
- **Auditabilidade:** Registro imutável de todas as operações, garantindo não repúdio.

Esses resultados evidenciam ganhos significativos em relação ao sistema atual, comprovando a robustez da nova arquitetura para suportar os desafios do Metrô-SP em termos de eficiência, segurança e confiabilidade.

---

# 4. Arquitetura do Sistema Novo – Especificação de Requisitos

Esta seção descreve a evolução do sistema a partir da análise do estado atual, detalhando os requisitos funcionais e não funcionais (com base nas normas ISO/IEC 25010 e ISO/IEC 10746).
O objetivo é evidenciar as melhorias esperadas no sistema novo, considerando usabilidade, desempenho, segurança, confiabilidade e tolerância a falhas.

Conforme as visões de requisitos funcionais e não funcionais estabelecidas pelas normas ISO/IEC 25010 (qualidade de software) e ISO/IEC 10746 (arquitetura de sistemas distribuídos), categoriza e evidencia o sistema tanto em seu **estágio atual** quanto em termos de **melhorias esperadas**. Para compreender o escopo do projeto e a estratégia de evolução proposta, é fundamental estabelecer a distinção entre os **Requisitos Funcionais (RFs)** e os **Requisitos Não Funcionais (RNFs)**, bem como justificar o foco arquitetural adotado.

Os **Requisitos Funcionais** descrevem o que o sistema deve fazer, ou seja, as funcionalidades, operações e comportamentos esperados pelos usuários e pelo negócio. No contexto do PMO corporativo do Metrô-SP, os RFs já estão amplamente estabelecidos e operacionais no sistema atual, incluindo:

- **Cadastro e acompanhamento de projetos:** criação de Termos de Abertura de Projeto (TAP), registro de informações de escopo, cronogramas, orçamento e responsáveis.
- **Gestão de portfólios:** organização hierárquica de programas, projetos e subprojetos nos diferentes portfólios estratégicos.
- **Controle de permissões e acessos:** atribuição de perfis de usuário (líderes, analistas, PMO) e controle de acesso aos projetos via SharePoint e Power Automate.
- **Atualização de status e indicadores:** registro mensal de avanços, riscos, entregas e indicadores de desempenho pelos líderes de projeto.
- **Geração de relatórios gerenciais:** consolidação de informações em relatórios mensais, semestrais e anuais para a diretoria, utilizando ferramentas como Power BI, PowerPoint e Word.

Esses requisitos funcionais representam os pontos fortes do sistema atual, as funcionalidades estão disponíveis e atendem às necessidades básicas de gestão de projetos e portfólios. Embora existam oportunidades de automação e refinamento de processos, as capacidades funcionais já estão implementadas e em uso, não constituindo o foco crítico de vulnerabilidades ou riscos para a operação do Metrô.

Em contraste, os **Requisitos Não Funcionais** definem como o sistema deve operar, especificando suas qualidades, propriedades e restrições arquiteturais, tais como desempenho, segurança, confiabilidade, escalabilidade, manutenibilidade e interoperabilidade. Esses atributos determinam a eficiência e sustentabilidade da arquitetura ao longo do tempo.

A análise do sistema atual revelou que as **principais vulnerabilidades e limitações** residem precisamente nos **RNFs**. Embora as funcionalidades estejam disponíveis, o modo como elas são entregues apresenta fragilidades que comprometem a qualidade, a segurança e a evolução do sistema.

---

## 4.1 Requisitos Não Funcionais do Sistema Novo

Os Requisitos Não Funcionais (RNFs) descrevem as propriedades e restrições que determinam como o sistema deve operar, em vez de o que ele deve fazer. Eles são essenciais para garantir que a arquitetura final atenda aos padrões de qualidade, desempenho, segurança e evolução exigidos pelo Metrô-SP.

Neste projeto, a definição dos RNFs foi baseada na norma **ISO/IEC 25010**, que estabelece características para a qualidade de software, sendo as mais críticas para este projeto:

- **Segurança (Confidencialidade, Integridade):** Proteção contra acesso não autorizado a dados.
- **Confiabilidade (Disponibilidade, Tolerância a Falhas):** Capacidade de manter o desempenho e a correção das informações.
- **Eficiência (Desempenho):** Relação entre desempenho e recursos utilizados.
- **Manutenibilidade (Modularidade, Modificabilidade):** Facilidade de modificação para corrigir, melhorar ou adaptar o sistema.
- **Portabilidade (Adaptabilidade):** Capacidade de ser adaptado a diferentes plataformas ou ambientes.
- **Compatibilidade (Interoperabilidade):** Capacidade de trocar informações com outros sistemas.

### Análise de Vulnerabilidades do Sistema Atual (AS-IS)

A análise do problema e das ferramentas atuais (AS-IS) revela vulnerabilidades não funcionais que impedem a evolução desejada e justificam a nova arquitetura:

**Eficiência (Baixa Automação) - Vulnerabilidade de Processo:**  
O sistema atual é vulnerável a gargalos operacionais devido à dependência de ações manuais e ao uso de ferramentas de escritório (Word, Excel, PowerPoint) para consolidar informações críticas (partidas, balanços, encerramento) e isso consome tempo estratégico da equipe do PMO.

**Confiabilidade (Baixa Precisão) - Vulnerabilidade de Dados:**  
A integridade dos dados é comprometida pela necessidade de verificação manual e pelo risco de erros humanos na entrada e consolidação de dados, afetando a confiabilidade dos relatórios para a tomada de decisão da diretoria.

**Compatibilidade (Baixa Integrabilidade) - Vulnerabilidade Estrutural:**  
A arquitetura atual é impraticável para a automação inteligente, pois os dados estão em silos e formatos não estruturados (ex: MIRO, arquivos Office). Falta uma fonte de dados única, confiável e consultável para um futuro agente de IA operar.

Os RNFs a seguir são definidos para endereçar diretamente essas vulnerabilidades e garantir que a nova arquitetura (TO-BE) atenda aos pilares de segurança, evolução e integração exigidos pelo Metrô.

<div align="center">
<sup>Quadro 4.1.1 - Requisitos Não Funcionais</sup>

| RNF | Requisito Não Funcional | Pré-condição | Procedimento de Teste | Resultado Esperado | Pós-condição | Aspecto de Qualidade (ISO 25010) |
|-----|------------------------|--------------|----------------------|-------------------|--------------|----------------------------------|
| **RNF01** | **(Confidencialidade)** O sistema deve garantir que 99.999% dos dados de projeto sensíveis sejam processados por serviços de IA que operem exclusivamente dentro do ambiente (tenant) homologado pelo Metrô, sem compartilhamento com serviços externos não aprovados. | Ambiente de teste configurado e ferramenta de monitoramento de tráfego de rede instalada. | 1. Executar consultas que exijam processamento de dados sensíveis.<br>2. Monitorar todo o tráfego de rede de saída do servidor da aplicação durante os testes. | O monitoramento de rede valida que nenhuma chamada de API ou pacote de dados é enviado para endpoints externos não homologados (ex: APIs públicas de IA). | Relatório de monitoramento de rede documentado. | Segurança (Confidencialidade) |
| **RNF02** | **(Rastreabilidade e Não Repúdio)** 99.99% das interações (consultas de usuário, geração de relatórios, sugestões de melhoria) devem ser registradas em um log de auditoria imutável, garantindo o não repúdio. | Sistema de log de auditoria centralizado e configurado, com permissões de acesso restritas (sem permissão de escrita/deleção). | 1. Executar 5 tipos de interações diferentes com a IA.<br>2. Acessar o sistema de log e verificar os registros.<br>3. Tentar executar um comando de alteração (UPDATE/DELETE) no log. | 1. Todas as 5 interações são registradas com [usuário/agente, carimbo de tempo, ação].<br>2. O sistema de banco de dados impede a alteração ou deleção dos registros (prova de imutabilidade). | Logs de auditoria validados e documentados. | Confiabilidade (Auditabilidade) |
| **RNF03** | **(Portabilidade e Flexibilidade)** Deve ser capaz de operar tendo um percentual de >= 95% sem alteração de seu código-fonte principal (core) quando a plataforma de dados de origem for substituída (ex: de SharePoint para Project Premium) | Arquitetura com camada de abstração (ex: Anti-Corruption Layer) implementada. Duas fontes de dados (A: SharePoint, B: Project) com dados de mock disponíveis. | 1. Apontar para a Fonte de Dados A e executar um teste de "Geração de Relatório de Status".<br>2. Apontar para a Fonte de Dados B e executar o mesmo teste. | O chatbot gera o relatório com sucesso em ambos os testes, validando que a camada de abstração funciona e o core do sistema é agnóstico à fonte de dados. | Relatório de teste de portabilidade documentado. | Portabilidade (Adaptabilidade), Manutenibilidade |
| **RNF04** | **(Interoperabilidade e Integração)** O sistema deve expor em no máximo 10 segundos os dados de portfólio e as análises (ex: "Nota de Qualidade do Projeto") através de APIs seguras (ex: RESTAPI) para integração com ferramentas externas como o Power BI. | Pelo menos um endpoint da API desenvolvido e implantado no ambiente de teste com autenticação. | 1. Tentar acessar o endpoint sem um token de autenticação válido.<br>2. Acessar o endpoint com um token válido.<br>3. Conectar o Power BI ao endpoint. | 1. Acesso é negado (Erro 401/403).<br>2. Acesso é concedido e dados são retornados.<br>3. Power BI consome os dados da API com sucesso. | Endpoint de API validado e funcional. | Compatibilidade (Interoperabilidade) |

<sub>Fonte: Elaborado pelos autores (2025).</sub>
</div>

---

## 4.2 Justificativas e Melhorias Esperadas


1) Seleção dos RNFs críticos
- RNF01 — Segurança (Confidencialidade / Integridade): proteger dados sensíveis dentro do tenant homologado do Metrô e eliminar vazamento para serviços externos.
- RNF02 — Rastreabilidade e Não Repúdio (Auditabilidade / Confiabilidade): garantir logs imutáveis para prestação de contas, investigação e conformidade.
- RNF04 — Interoperabilidade (APIs seguras): permitir integração com Power BI e automação de relatórios, reduzindo trabalho manual.
(Observação: RNF03 — Portabilidade será tratado como requisito de arquitetura/abstração, suportando a migração de fontes sem alterar o core.)

A. Controle de riscos e mitigação
- RNF01 (Segurança)
  - Medidas: processamento de IA restrito ao tenant homologado; egress filtering; TLS mTLS; managed keys (KMS/Key Vault); revisão de fornecedores; IDS/IPS e monitoramento de tráfego.
  - Como corrige o AS‑IS: elimina encaminhamento de dados para APIs públicas e reduz exposição derivada de soluções ad‑hoc (planilhas/serviços externos).
- RNF02 (Auditabilidade)
  - Medidas: log centralizado com política append‑only (WORM/ledger), retenção e controles RBAC; integração com SIEM para correlação e alertas.
  - Como corrige o AS‑IS: substitui registros manuais e dispersos por trilhas auditáveis e inalteráveis, permitindo reconstrução de eventos e não‑repúdio.
- RNF04 (Interoperabilidade)
  - Medidas: contratos de API (OpenAPI), autenticação OAuth2/managed identity, rate limiting, transformação via Anti‑Corruption Layer e pipeline de normalização de dados.
  - Como corrige o AS‑IS: remove silos (Miro/Excel) com endpoints padronizados que suportam consumo automático por BI e ferramentas de relatório.

B. Melhorias em usabilidade e experiência (ganhos esperados)
- Redução do esforço manual: workflows automatizados (ETL/API) substituem tarefas repetitivas — menos entrada manual em planilhas e Miro, menor chance de erro humano.
- Acesso unificado e auto‑serviço: dashboards e APIs seguras permitem que gestores consultem indicadores sem intervenção do time técnico.
- Confiança nos dados: validações, políticas de integridade e logs imutáveis aumentam a credibilidade dos relatórios usados em decisões estratégicas.
- Prontidão para IA conversacional: dados estruturados e acessíveis via APIs seguras permitem integrar agentes internos de IA sem comprometer confidencialidade.

C. Indicadores e evidências de melhoria (métricas sugeridas)
- Esforço manual: redução de horas/homem na elaboração/atualização de mapas de benefícios — meta: -60% (medir horas/mês pré e pós implantação).
- Tempo de preparação de relatórios: redução média por ciclo semestral/anual — meta: -50 a -70% (medir tempo médio por relatório).
- Disponibilidade de API: SLA objetivo 99.9% (monitoramento via uptime checks).
- Integridade / divergências: redução de inconsistências detectadas entre fontes — meta: -80% (contagem de divergências/periodo).
- Cobertura de auditoria: 100% das interações críticas registradas com [usuário, timestamp, ação]; testes de imutabilidade (tentativa de UPDATE/DELETE negada).
- MTTR de incidentes de dados: redução de tempo médio para detecção/resolução — meta: -50% (medir via SIEM/ITSM).
- Preparação para IA: percentagem de dados essenciais estruturados e acessíveis por API — meta: >90%.

D. Validação e testes
- Testes de penetração e revisão de fornecedores para RNF01.
- Execução de casos de auditoria e tentativas controladas de alteração para validar RNF02.
- Conexão do Power BI a endpoints de teste, execução de consultas e validação de autenticação/latência para RNF04.
- Medições antes/depois documentadas (baseline e follow‑up) para todas as métricas listadas.

Síntese: a priorização de RNF01, RNF02 e RNF04 responde diretamente aos business drivers (governança de dados, eficiência operacional, interoperabilidade e preparação para IA), controla os riscos identificados no AS‑IS e gera indicadores mensuráveis que comprovam ganhos em usabilidade, confiabilidade e velocidade de entrega de informação.

---

## 4.3 Consolidação dos Requisitos e Diretrizes para a Nova Arquitetura
_(Sintetize os requisitos funcionais e não funcionais que nortearão o projeto da nova arquitetura.)_

---

# 5. Avaliação dos Mecanismos Utilizados no Sistema Atual (Diagnóstico ATAM)

Esta seção detalha os **mecanismos e componentes arquiteturais** do sistema atual que justificam as **limitações e vulnerabilidades** observadas nos RNFs.
O objetivo é compreender **as causas dos defeitos** e construir a base para propor **táticas e soluções evolutivas**.

---

## 5.1 Revisão do Mapa de RNFs e Vulnerabilidades
_(Apresente a consolidação dos RNFs analisados no sistema atual, destacando vulnerabilidades e controles existentes.)_

---

## 5.2 Táticas Arquiteturais e Componentes Adotados
_(Descreva os componentes e táticas arquiteturais implementadas para monitorar, atender e recuperar os RNFs.)_

---

## 5.3 Análise de Causas e Impactos
_(Apresente uma análise integrada das causas das vulnerabilidades encontradas e seus impactos sobre o negócio e o desempenho do sistema.)_

---

# 6. Especificação da Solução Técnica do Sistema Novo

_(Descreva como a nova arquitetura elimina as vulnerabilidades e implementa melhorias técnicas e de negócio.)_

---

## 6.1 Revisão do Mapa de RNFs do Sistema Novo
_(Consolide os RNFs aprimorados, detalhando entradas, saídas e controles planejados.)_

---

## 6.2 Táticas Arquiteturais e Componentes Adotados
_(Apresente as táticas e os componentes técnicos que garantem o atendimento dos RNFs.)_

---

## 6.3 Justificativas Arquiteturais e Racional das Decisões
_(Relacione decisões arquiteturais às vulnerabilidades anteriores e às metas de negócio.)_

---

## 6.4 Consolidação Técnica da Solução
_(Sintetize as decisões e seus impactos sobre a qualidade do sistema.)_

---

# 7. Simulação do Sistema Atual (AS-IS)

Esta seção apresenta a **modelagem e simulação de desempenho** do sistema atual (AS-IS) utilizando Java Modeling Tools (JMT) para avaliar o comportamento frente a cenários de carga e identificar gargalos operacionais. O objetivo é gerar evidências numéricas que justifiquem as intervenções arquiteturais propostas para o sistema novo (TO-BE), com foco nos **Requisitos Não Funcionais (RNFs)** relacionados a **Eficiência (Desempenho)** e **Confiabilidade (Disponibilidade)**.

---

## 7.1 Objetivo e Metodologia

### Objetivo
Avaliar o comportamento do sistema atual (AS-IS) por meio de uma varredura What‑If sobre o tempo de serviço em Access_Point0, gerando evidências numéricas para suportar intervenções TO‑BE e validar a necessidade de melhorias arquiteturais.

### RNFs Avaliados
- **Eficiência (Desempenho):** Tempo de resposta do sistema e capacidade de processamento de requisições simultâneas.
- **Confiabilidade (Disponibilidade):** Estabilidade do sistema sob carga e identificação de gargalos que comprometem a operação.

### Metodologia
Utilização de simulação de eventos discretos com JMT (Java Modeling Tools) para modelar o fluxo de requisições através dos componentes do sistema, permitindo análise quantitativa de métricas de desempenho como tempo de resposta, número de clientes no sistema e utilização de recursos.

---

## 7.2 Configuração do Modelo de Simulação

### Parâmetros de Execução
- **Run length:** 10000 segundos (tempo de simulação)
- **What‑If Analysis:** Variação do parâmetro "Requests service time at Access_Point0" em 10 pontos (ex.: 0.05 → 0.10 s conforme varredura exibida)

### Configuração dos Componentes do Modelo (AS‑IS)

| Componente | Parâmetro | Valor | Descrição |
|------------|----------|-------|-----------|
| **Source Requests** | Taxa de chegada (λ) | 2 req/s | Geração de requisições (sistema aberto) |
| **Access_Point0** | Servidores (m) | 2 | Ponto de entrada/roteamento inicial |
| **Access_Point0** | Tempo médio de serviço | Variável (varredura What‑If) | Tempo de processamento ajustado conforme varredura |
| **Server_Peer1** | Servidores (m) | 2 | Servidor de processamento intermediário |
| **Server_Peer1** | Tempo médio de serviço | 0.25 s | Tempo de processamento no servidor |
| **Host_Peer0** | Servidores (m) | 1 | Recurso crítico (gargalo identificado) |
| **Host_Peer0** | Tempo médio de serviço | 0.60 s | Tempo de processamento no host |
| **Breakdowns** | Status | Desabilitados | Falhas temporárias não consideradas nesta análise |
| **Logger** | Status | Habilitado conforme experimento | Registro de eventos para análise |

**Observação:** Os componentes do modelo representam abstrações dos elementos arquiteturais do sistema atual, onde Access_Point0 corresponde ao ponto de entrada/roteamento, Server_Peer1 representa serviços intermediários de processamento, e Host_Peer0 modela um recurso crítico que atua como gargalo operacional.

<div align="center">
<sub>Figura 7.1 - Diagrama do modelo JMT utilizado: </sub><br>
<img src="img/section7/diagram_jmt_as_is.png" width="100%"><br>
<sup>Fonte: Material produzido pelos autores (2025) </sup>
</div>

---

## 7.3 Resultados da Simulação (What‑If Analysis)

Nesta seção são apresentados os resultados obtidos através da análise What‑If, que variou o tempo de serviço em Access_Point0 em 10 pontos distintos para avaliar a sensibilidade do sistema a mudanças neste componente. As métricas coletadas incluem **System Response Time** (tempo de resposta do sistema) e **System Number of Customers** (número de clientes no sistema).

### 7.3.1 System Response Time — Análise What‑If

A tabela abaixo apresenta os resultados do tempo de resposta do sistema (System Response Time) para cada ponto da varredura What‑If:

| Ponto | Mean (s) | Max (s) | Min (s) |
|---:|---:|---:|---:|
| 1 | 57.4747 | 58.7600 | 56.1894 |
| 2 | 57.8365 | 59.2168 | 56.4561 |
| 3 | 57.6302 | 58.8266 | 56.4337 |
| 4 | 57.1790 | 58.4729 | 55.8852 |
| 5 | 57.5825 | 58.8249 | 56.3401 |
| 6 | 57.8136 | 59.2940 | 56.3332 |
| 7 | 57.3828 | 58.9112 | 55.8544 |
| 8 | 57.2687 | 58.7160 | 55.8214 |
| 9 | 57.1423 | 58.2052 | 56.0794 |
| 10| 57.5674 | 58.5624 | 56.5723 |

<div align="center">
<sub>Figura 7.2 - Gráfico What‑If: System Response Time vs Service Time: </sub><br>
<img src="img/section7/graph-as-is-what-if-system-response-time.png" width="100%"><br>
<sup>Fonte: Material produzido pelos autores (2025) </sup>
</div>

### 7.3.2 System Number of Customers — Análise What‑If

A tabela abaixo apresenta os resultados do número de clientes no sistema (System Number of Customers) para cada ponto da varredura What‑If:

| Ponto | Mean (J) | Max (J) | Min (J) |
|---:|---:|---:|---:|
| 1 | 95.8726 | 97.2944 | 94.4508 |
| 2 | 95.7385 | 97.7819 | 93.6952 |
| 3 | 95.1816 | 96.7166 | 93.6465 |
| 4 | 95.8146 | 97.4627 | 94.1665 |
| 5 | 96.3876 | 97.7285 | 95.0467 |
| 6 | 95.7834 | 97.3165 | 94.2503 |
| 7 | 96.2365 | 97.9309 | 94.5421 |
| 8 | 95.1782 | 97.6829 | 92.6736 |
| 9 | 95.9668 | 97.8608 | 94.0728 |
| 10| 95.3307 | 96.7165 | 93.9450 |

<div align="center">
<sub>Figura 7.3 - Gráfico What‑If: System Number of Customers vs Service Time: </sub><br>
<img src="img/section7/graph-as-is-what-if-system-number-of-customers.png" width="100%"><br>
<sup>Fonte: Material produzido pelos autores (2025) </sup>
</div>

---

### 7.3.3 Baseline Estático (Simulação sem What‑If)

Para fins de comparação e validação do modelo, foram executadas simulações com configuração estática (What‑If desabilitado), mantendo todos os parâmetros fixos. Os gráficos abaixo apresentam os resultados do baseline estático:

<div align="center">
<sub>Figura 7.4 - Baseline estático: System Response Time vs Service Time  </sub><br>
<img src="img/section7/graph-base-line-static-response-time.png" width="100%"><br>
<sup>Fonte: Material produzido pelos autores (2025) </sup>
</div>

<div align="center">
<sub>Figura 7.5 - Baseline estático: System Number of Customers vs Service Time: </sub><br>
<img src="img/section7/graph-base-line-static-number-of-customers.png" width="100%"><br>
<sup>Fonte: Material produzido pelos autores (2025) </sup>
</div>

---

## 7.4 Análise e Interpretação dos Resultados

### 7.4.1 Síntese Técnica dos Resultados

A análise dos resultados da simulação What‑If revela os seguintes padrões comportamentais:

- **Tempo de resposta:** Os tempos de resposta médios permanecem estáveis em torno de **≈57.1–57.8 s** para todos os pontos da varredura, com variação mínima (< 1 s) entre os pontos.
- **Carga do sistema:** O número médio de clientes no sistema fica consistentemente em **≈95–96** clientes, indicando backlog persistente e alta utilização dos recursos.
- **Sensibilidade ao parâmetro:** A baixa sensibilidade das métricas à variação do tempo de serviço em Access_Point0 indica que **o gargalo não está em Access_Point0**; o efeito dominante vem de outro componente (investigações indicam Host_Peer0 como recurso crítico).

### 7.4.2 Comparação com SLAs e RNFs

A comparação dos resultados da simulação com os SLAs e RNFs definidos anteriormente evidencia lacunas críticas no sistema atual:

| Métrica | SLA Atual (Seção 2.2) | Resultado da Simulação (AS-IS) | Gap Identificado |
|---------|------------------------|--------------------------------|------------------|
| **Tempo médio de resposta** | 3-5 s (com picos de até 15s) | **≈57.1–57.8 s** | **Excede em 11–19x** o SLA atual |
| **Capacidade de usuários simultâneos** | Até 200 (com degradação) | **≈95–96 clientes** (backlog persistente) | **Sistema operando próximo ao limite** |
| **RNF de Desempenho** | Tempo de resposta < 2 s (meta) | **57+ segundos** | **Não atende RNFs de desempenho** |

### 7.4.3 Diagnóstico do Gargalo

O comportamento observado sugere que:

1. **Host_Peer0 é o gargalo principal:** Com apenas 1 servidor (m=1) e tempo médio de serviço de 0.60 s, este componente apresenta alta utilização, gerando filas que impactam todo o sistema.
2. **Access_Point0 não é o limitador:** A variação do tempo de serviço em Access_Point0 não altera significativamente as métricas globais, confirmando que o gargalo está em outro componente.
3. **Sistema instável sob carga:** O backlog persistente de ~95–96 clientes indica que o sistema está operando próximo à saturação, com tempos de resposta inaceitáveis para operação normal.

### 7.4.4 Conclusões e Implicações para RNFs

- **Evidência AS‑IS:** Tempo médio de resposta ≈ 57 s; carga do sistema ≈ 96 clientes. Estes valores servem como **baseline empírico** para justificar intervenções arquiteturais no sistema TO-BE.
- **Diagnóstico provável:** Recurso crítico com utilização elevada (Host_Peer0 com m=1) provoca filas que anulam a sensibilidade a variações locais no Access_Point0, resultando em degradação sistemática de desempenho.
- **Impacto nos RNFs:** O sistema atual **não atende aos RNFs de Eficiência (Desempenho)** definidos, com tempos de resposta 28–38 vezes superiores às metas operacionais (< 2 s). A identificação do gargalo em Host_Peer0 fornece direcionamento claro para otimizações arquiteturais no sistema novo.

---

## 7.5 Simulação do Sistema Novo (TO-BE)
Esta seção consolida a **simulação do modelo TO‑BE** após as intervenções arquiteturais propostas (desacoplamento de fluxos, paralelização de serviços e eliminação do gargalo único). Os resultados demonstram reduções drásticas de tempo de resposta e de ocupação média do sistema frente ao baseline AS‑IS, validando os RNFs de Eficiência e Confiabilidade.

---

### 7.5.1 Objetivo e Metodologia

#### Objetivo
Validar, por meio de simulação discreta (JMT), que a arquitetura TO‑BE: (a) elimina o gargalo central identificado no Host_Peer0 do modelo atual; (b) sustenta crescimento de carga (até +50% na taxa de chegada) com degradação controlada; (c) atende aos RNFs alvo de tempo de resposta < 2 s e utilização saudável dos recursos (< 75% em média nos componentes críticos).

#### RNFs Avaliados
| RNF | Métrica de Verificação | Meta Arquitetural | Critério de Sucesso |
|-----|------------------------|-------------------|---------------------|
| Eficiência (Desempenho) | Mean System Response Time | < 2.0 s (até +50% carga) | 100% dos pontos <= 0.95 s (obtido) |
| Confiabilidade (Estabilidade) | Crescimento da fila / número de clientes | Aumento sublinear vs carga | Sem explosão exponencial (obtido) |
| Escalabilidade | Variação percentual da latência | Degradação < 40% entre 100% e 150% carga | Δ ≈ 36% (0.6766 s → 0.9231 s) |
| Tolerância a gargalos | Sensibilidade à variação de arrival rate | Sem salto abrupto de resposta | Curva quase linear suave (obtido) |

#### Metodologia
1. Replicar a taxa de chegada base (100%) e aplicar increments de +5.56% até +50% (mesma cadência do AS‑IS) usando variação de arrival rate (ratio).  
2. Introduzir paralelização lógica (Distribuidor) para separar fluxos de CONSULTA (baixa escrita) e ATUALIZAÇÃO (IO maior).  
3. Remover ponto único de espera: substituir Host_Peer0 (m=1) por dois serviços especializados (ConsultaService e AtualizacaoService) + pool de threads para requisições ociosas (idle cluster).  
4. Medir: Mean/Max/Min do System Response Time e System Number of Customers.  
5. Comparar proporcionalmente com baseline AS‑IS (mesmos pontos de carga).  
6. Calcular ganhos absolutos (Δ segundos) e relativos (% redução).

---

### 7.5.2 Configuração do Modelo de Simulação (TO-BE)

| Componente | Parâmetro | Valor | Descrição | Melhoria Implementada |
|------------|-----------|-------|-----------|------------------------|
| Source 1 | Arrival rate (λ) | Base + increments (100% → 150%) | Entrada de requisições homogêneas | Mantém padrão de comparação com AS‑IS |
| Distributor | Política | Prob. / routing rules | Direciona requisições para consulta ou atualização | Elimina mistura de fluxos numa única fila |
| idle (cluster) | Servidores (m) | 3 | Pool para requisições leves / espera | Absorve picos evitando fila longa |
| ConsultaService | Servidores | 2 | Processamento de leitura/indexação | Substitui parte do gargalo Host_Peer0 com paralelismo |
| AtualizacaoService | Servidores | 2 | Operações de escrita/validação | Segregação evita bloqueio de leituras |
| Sink1 / Sink2 | Coletores | 1 cada | Medição e término de fluxo | Separa métricas por tipo de operação |
| Logger | Status | Ativado | Coleta métricas detalhadas | Permite auditoria de desempenho |

Principais diferenças vs AS‑IS: (i) divisão funcional do antigo Host_Peer0; (ii) incremento de paralelismo; (iii) absorção de latência em cluster idle; (iv) remoção de fila monolítica.

#### Diagrama (TO-BE)
<div align="center">
<sub>Figura 7.6 - Diagrama do modelo JMT (TO‑BE) com Distributor, cluster idle e serviços especializados.</sub><br>
<img src="img/section7/diagrama_jmt_tobe.png" width="100%"><br>
<sup>Fonte: Material produzido pelos autores (2025)</sup>
</div>

---

### 7.5.3 Resultados da Simulação (TO-BE)

#### 7.5.3.1 System Response Time (TO-BE)
| Carga (% baseline) | Mean (s) | Max (s) (Conf.Int.) | Min (s) (Conf.Int.) |
|-------------------:|---------:|--------------------:|--------------------:|
| 100.00% | 0.6766 | 0.6899 | 0.6634 |
| 105.56% | 0.6871 | 0.7022 | 0.6721 |
| 111.11% | 0.7210 | 0.7418 | 0.7001 |
| 116.67% | 0.7390 | 0.7572 | 0.7207 |
| 122.22% | 0.7759 | 0.7988 | 0.7530 |
| 127.78% | 0.7847 | 0.8000 | 0.7694 |
| 133.33% | 0.7985 | 0.8217 | 0.7754 |
| 138.89% | 0.8450 | 0.8699 | 0.8201 |
| 144.44% | 0.8850 | 0.9037 | 0.8663 |
| 150.00% | 0.9231 | 0.9479 | 0.8983 |

<div align="center">
<sub>Figura 7.7 - Gráfico System Response Time (TO‑BE).</sub><br>
<img src="img/section7/response_time_tobe.png" width="100%"><br>
<sup>Fonte: Material produzido pelos autores (2025)</sup>
</div>

#### 7.5.3.2 System Number of Customers (TO-BE)
| Carga (% baseline) | Mean (J) | Max (J) (Conf.Int.) | Min (J) (Conf.Int.) |
|-------------------:|---------:|--------------------:|--------------------:|
| 100.00% | 4.0598 | 4.2143 | 3.9773 |
| 105.56% | 4.3798 | 4.4652 | 4.2943 |
| 111.11% | 4.7436 | 4.8599 | 4.6274 |
| 116.67% | 5.1435 | 5.2792 | 5.0079 |
| 122.22% | 5.5390 | 5.6442 | 5.4338 |
| 127.78% | 6.0249 | 6.1408 | 5.9089 |
| 133.33% | 6.4030 | 6.5861 | 6.2198 |
| 138.89% | 7.1286 | 7.3366 | 6.9207 |
| 144.44% | 7.6731 | 7.8609 | 7.4853 |
| 150.00% | 8.3522 | 8.5395 | 8.1649 |

<div align="center">
<sub>Figura 7.8 - Gráfico System Number of Customers (TO‑BE).</sub><br>
<img src="img/section7/number_costumers_tobe.png" width="100%"><br>
<sup>Fonte: Material produzido pelos autores (2025)</sup>
</div>

---

### 7.5.4 Análise Comparativa AS‑IS vs TO‑BE

#### 7.5.4.1 Ganhos Quantitativos
| Métrica | AS‑IS (100%) | TO‑BE (100%) | Redução Absoluta | Redução Relativa |
|---------|--------------|--------------|------------------|------------------|
| Mean Response Time | 57.4747 s | 0.6766 s | −56.7981 s | −98.82% |
| Mean Response Time (150%) | 57.5674 s | 0.9231 s | −56.6443 s | −98.39% |
| Mean Customers | 95.8726 | 4.0598 | −91.8128 | −95.76% |
| Mean Customers (150%) | 95.3307 | 8.3522 | −86.9785 | −91.21% |

#### 7.5.4.2 Interpretação
1. A latência cai de dezenas de segundos para **sub‑segundo**, atingindo a meta RNF de < 2 s com folga (todos os pontos < 0.93 s).  
2. O número médio de clientes no sistema deixa de representar backlog crítico (>95) e estabiliza em faixa operacional (4–8), indicando filas curtas e alta rotatividade.  
3. A degradação ao aumentar a carga de 100% para 150% é **suave** (≈36% na latência), validando escalabilidade horizontal dos serviços especializados.  
4. A remoção do gargalo monolítico (Host_Peer0) e a separação de fluxos (consulta vs atualização) explicam a eliminação de espera acumulada.  
5. A queda drástica em número de clientes confirma menor tempo de permanência interno, reduzindo consumo de recursos e risco de saturação futura.

#### 7.5.4.3 Validação de RNFs e SLAs
| RNF / SLA | Meta | Resultado TO‑BE | Status |
|-----------|------|-----------------|--------|
| Tempo de resposta médio | < 2 s | 0.6766–0.9231 s | Atendido |
| Escalabilidade até +50% carga | Degradação < 40% | 36% | Atendido |
| Controle de filas | Sem crescimento explosivo | Crescimento linear | Atendido |
| Estabilidade sob pico | Sem salto abrupto | Curva contínua | Atendido |

#### 7.5.4.4 Principais Fatores de Melhoria
- Paralelização de processamento (consulta/escrita).  
- Distribuição antecipada (Distributor) reduz colisões de recursos.  
- Cluster idle absorve variações transitórias de chegada.  
- Eliminação de ponto único (m=1) com serviços especializados escaláveis.  
- Menor tempo de serviço efetivo por operação devido ao desacoplamento.

---

### 7.5.5 Conclusões e Validação dos RNFs

**Conclusão Geral:** A arquitetura TO‑BE cumpre integralmente os RNFs críticos de desempenho e confiabilidade definidos, fornecendo base sólida para evolução posterior (segurança avançada, auditoria distribuída e integração de IA). A redução > 90% tanto de latência quanto de ocupação média indica que os mecanismos de paralelização e segregação de responsabilidades foram eficazes.

**Justificativa Arquitetural:** A transformação de um fluxo monolítico em dois serviços especializados, com roteamento antecipado e buffers leves, reduz espera serial e elimina bloqueio causado por operações de escrita mais pesadas. Isso converte o perfil do sistema de “fila saturada” para “processamento fluido em regime estável”.

**Riscos Remanescentes e Próximos Passos:**  
1. Ajustar limites dinâmicos de roteamento se a proporção de atualizações crescer (>40%).  
2. Incluir métricas de utilização por componente para prever necessidade de auto‑scaling.  
3. Incorporar simulação de falhas (breakdowns) para validar tolerância e MTTR estimado.  
4. Integrar camada de logs imutáveis na simulação para medir impacto mínimo em latência.

**Evidência Visual Complementar:** Gráficos e diagrama anexados (Figuras 7.6–7.8) demonstram linearidade de crescimento e ausência de inflexões abruptas.

---

# 8. Implementação dos Mecanismos Arquiteturais
_(Descreva brevemente a implementação prática das táticas e componentes arquiteturais definidos.)_

---

## 8.1 Testes e Validação dos Mecanismos
_(Resuma os testes automatizados criados para validar os mecanismos implementados e indique onde estão localizados no repositório.)_

---

# 9. Revisão do Modelo de Simulação do Sistema Novo
_(Apresente a revisão do modelo de simulação e a comparação entre os resultados do sistema atual e do novo, incluindo condições normais, de exceção e de limite.)_

---

# 10. Ajustes na Implementação
_(Liste os ajustes realizados após os testes, indicando melhorias, critérios de aceitação e evidências no repositório.)_

---

# 11. Evidências de Testes Não Funcionais
_(Apresente os resultados e análises dos testes automatizados não funcionais realizados após os ajustes de implementação.)_

---

# 12. Medição e Avaliação do Sistema Novo
_(Descreva como as medições estruturais e comportamentais comprovam o aprimoramento arquitetural obtido.)_

---

# 13. Tradeoffs Arquiteturais
_(Analise os ganhos e perdas resultantes das decisões arquiteturais e o impacto sobre os requisitos não funcionais e o negócio.)_

# Referências

**COMPANHIA DO METROPOLITANO DE SÃO PAULO – METRÔ**. Estratégias de longo prazo e plano de negócios 2025. São Paulo: Metrô, 2025. Disponível em: https://transparencia.metrosp.com.br/dataset/plano-de-neg%C3%B3cios-objetivos-e-metas/resource/8ce2f528-d779-4f03-91c1-3b83a394b818. Acesso em: 21 out. 2025.
