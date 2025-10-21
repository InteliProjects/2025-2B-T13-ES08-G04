<Table>
  <tr>
    <td><a href= "https://www.metro.sp.gov.br/"><img src="img/logo-metrosp.png" alt="Metro SP" border="0" width="40%"></td>
    <td>
      <a href= "https://www.inteli.edu.br/"><img src="img/logo-Inteli.png" alt="Inteli - Instituto de Tecnologia e Liderança" border="0"></a>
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
Incluir Sumário

# Projeto · Módulo 08 – Arquitetura Digital Segura e Tolerante a Falhas

---

# 1. Introdução

## 1.1 Termos e Abreviações
_(Liste e defina siglas, termos técnicos e nomenclaturas utilizadas no projeto.)_

## 1.2 Contexto e Motivação
_(Descreva o contexto do parceiro, o problema identificado e a motivação para o desenvolvimento da solução.)_

## 1.3 Objetivo
_(Apresente o objetivo geral e os objetivos específicos do projeto.)_

---

# 2. Descrição do Sistema Atual

## 2.1 Visão Geral e Contexto de Negócio
_(Descreva o sistema atual sob a ótica arquitetural e de negócio, destacando seus pontos fortes e oportunidades de melhoria.)_

### Business Drivers e Finalidade Baseada em Dados
- **Setor de aplicação:** _(Informe o(s) setor(es) ou domínio(s) de atuação do sistema.)_
- **Adição de valor:** _(Explique como o sistema agrega valor ao negócio ou aos usuários.)_
- **Processos de negócio e fluxos críticos suportados:**
  _(Descreva os fluxos de negócio suportados e o papel do sistema nesses fluxos. Inclua diagramas, fluxogramas ou tabelas se necessário.)_
- **Volumes operacionais:**
  _(Informe dados quantitativos como número de usuários, transações, registros, incidentes ou falhas relevantes.)_
- **Estratégias de crescimento:**
  _(Explique planos ou estratégias de evolução do sistema frente aos desafios identificados.)_

---

## 2.2 Riscos e Oportunidades
_(Identifique riscos e oportunidades associados ao sistema atual, considerando aspectos técnicos, de negócio e legais.)_

### Matriz de Riscos
_(Insira aqui uma tabela com probabilidade × impacto dos riscos identificados.)_

### Riscos ligados ao sistema
_(Liste vulnerabilidades técnicas, de negócio ou de conformidade legal observadas no sistema.)_

### Oportunidades de melhoria dos SLAs
_(Descreva possibilidades de aprimorar níveis de serviço, incluindo segurança, disponibilidade, desempenho e tolerância a falhas.)_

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
_(Descreva os cenários de simulação definidos, os dados utilizados, as execuções realizadas e os resultados obtidos.)_

- **Cenários de simulação:** _(Liste os cenários e parâmetros simulados.)_
- **Dados e evidências:** _(Apresente os registros de simulação e as métricas observadas.)_

---

## 3.3 Consolidação dos Resultados da Simulação
_(Apresente uma análise integrada dos resultados obtidos nas simulações, destacando os principais achados e implicações para a arquitetura do sistema.)_

---

# 4. Arquitetura do Sistema Novo – Especificação de Requisitos

Esta seção descreve a **evolução do sistema** a partir da análise do estado atual, detalhando os **requisitos funcionais e não funcionais** (com base nas normas ISO/IEC 25010 e ISO/IEC 10746).
O objetivo é evidenciar as melhorias esperadas no sistema novo, considerando **usabilidade, desempenho, segurança, confiabilidade e tolerância a falhas**.

---

## 4.1 Requisitos Não Funcionais do Sistema Novo
_(Mapeie os requisitos não funcionais priorizados para orientar o desenvolvimento do novo sistema.)_

- **Requisitos vulneráveis no sistema atual:** _(Liste e descreva sucintamente os RNFs com fragilidades observadas.)_
- **Seleção dos RNFs críticos (2 a 4):** _(Justifique a escolha dos RNFs que terão foco no projeto, relacionando-os às estratégias do negócio e aos riscos identificados.)_

---

## 4.2 Justificativas e Melhorias Esperadas
_(Apresente a argumentação técnica e de negócio para os RNFs selecionados, evidenciando os ganhos projetados para o novo sistema.)_

- **Controle de riscos e mitigação:** _(Explique como o novo sistema corrige os problemas identificados no atual.)_
- **Melhorias em usabilidade e experiência:** _(Descreva ganhos esperados de eficiência e confiabilidade.)_
- **Indicadores e evidências de melhoria:** _(Liste métricas que poderão comprovar os resultados esperados.)_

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

# 7. Simulação do Sistema Novo
_(Apresente a simulação comparativa entre o sistema atual e o sistema novo, evidenciando as melhorias obtidas nos RNFs selecionados.)_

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

---

# 14. [A construir]
_(As próximas seções serão adicionadas conforme os artefatos da Sprint 5 forem definidos.)_

# Referências
_conteúdo_
