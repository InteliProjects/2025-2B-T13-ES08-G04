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
_(Apresente os elementos e parâmetros da simulação, evidenciando como o modelo representa o comportamento do sistema atual.)_

- **Elementos do sistema envolvidos nos RNFs selecionados:**  
  _(Liste os componentes, módulos, serviços ou processos do sistema que serão considerados na simulação, e associe-os aos RNFs analisados.)_

- **Estrutura e conexões entre os elementos:**  
  _(Descreva as relações entre os componentes simulados e justifique a escolha dos parâmetros de simulação. Pode incluir diagramas, fluxos de dados, filas, threads e elementos paralelos de processamento.)_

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
| **RNF01** | **(Confidencialidade)** O sistema deve garantir que 100% dos dados de projeto sensíveis sejam processados por serviços de IA que operem exclusivamente dentro do ambiente (tenant) homologado pelo Metrô, sem compartilhamento com serviços externos não aprovados. | Ambiente de teste configurado e ferramenta de monitoramento de tráfego de rede instalada. | 1. Executar consultas que exijam processamento de dados sensíveis.<br>2. Monitorar todo o tráfego de rede de saída do servidor da aplicação durante os testes. | O monitoramento de rede valida que nenhuma chamada de API ou pacote de dados é enviado para endpoints externos não homologados (ex: APIs públicas de IA). | Relatório de monitoramento de rede documentado. | Segurança (Confidencialidade) |
| **RNF02** | **(Rastreabilidade e Não Repúdio)** 100% das interações (consultas de usuário, geração de relatórios, sugestões de melhoria) devem ser registradas em um log de auditoria imutável, garantindo o não repúdio. | Sistema de log de auditoria centralizado e configurado, com permissões de acesso restritas (sem permissão de escrita/deleção). | 1. Executar 5 tipos de interações diferentes com a IA.<br>2. Acessar o sistema de log e verificar os registros.<br>3. Tentar executar um comando de alteração (UPDATE/DELETE) no log. | 1. Todas as 5 interações são registradas com [usuário/agente, carimbo de tempo, ação].<br>2. O sistema de banco de dados impede a alteração ou deleção dos registros (prova de imutabilidade). | Logs de auditoria validados e documentados. | Confiabilidade (Auditabilidade) |
| **RNF03** | **(Portabilidade e Flexibilidade)** Deve ser capaz de operar sem alteração de seu código-fonte principal (core) quando a plataforma de dados de origem for substituída (ex: de SharePoint para Project Premium), conforme premissa. | Arquitetura com camada de abstração (ex: Anti-Corruption Layer) implementada. Duas fontes de dados (A: SharePoint, B: Project) com dados de mock disponíveis. | 1. Apontar para a Fonte de Dados A e executar um teste de "Geração de Relatório de Status".<br>2. Apontar para a Fonte de Dados B e executar o mesmo teste. | O chatbot gera o relatório com sucesso em ambos os testes, validando que a camada de abstração funciona e o core do sistema é agnóstico à fonte de dados. | Relatório de teste de portabilidade documentado. | Portabilidade (Adaptabilidade), Manutenibilidade |
| **RNF04** | **(Interoperabilidade e Integração)** O sistema deve expor os dados de portfólio e as análises (ex: "Nota de Qualidade do Projeto") através de APIs seguras (ex: RESTAPI) para integração com ferramentas externas como o Power BI. | Pelo menos um endpoint da API desenvolvido e implantado no ambiente de teste com autenticação. | 1. Tentar acessar o endpoint sem um token de autenticação válido.<br>2. Acessar o endpoint com um token válido.<br>3. Conectar o Power BI ao endpoint. | 1. Acesso é negado (Erro 401/403).<br>2. Acesso é concedido e dados são retornados.<br>3. Power BI consome os dados da API com sucesso. | Endpoint de API validado e funcional. | Compatibilidade (Interoperabilidade) |

<sub>Fonte: Elaborado pelos autores (2025).</sub>
</div>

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

