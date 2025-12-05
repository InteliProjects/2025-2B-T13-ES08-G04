# Orçamento Financeiro do Projeto

&emsp;Este documento abrange o orçamento financeiro em relação à fase inicial do projeto — **proposição e validação de arquitetura de sistema** para o PMO do Metrô-SP. O foco é o desenvolvimento de artefatos de arquitetura e simulações de Requisitos Não Funcionais (RNFs), sem desenvolvimento funcional, neste caso.


## 1. Equipe Técnica (10 semanas)

&emsp;A estruturação da equipe técnica considerou a abrangência do projeto e referências salariais de mercado em relação à capital de São Paulo, como as fornecidas pelo [Glassdoor](https://www.glassdoor.com.br/Sal%C3%A1rios/). A composição da equipe técnica foi cuidadosamente definida para atender às demandas específicas do projeto, que envolve a proposição e validação de uma arquitetura de software flexível.

- **Arquiteto de Software Sênior:** Responsável por desenhar a arquitetura de referência, definir padrões de integração, segurança, rastreabilidade e garantir aderência às normas ISO/IEC 25010 e 10746. Essencial para propor soluções robustas frente aos requisitos não funcionais críticos (confidencialidade, interoperabilidade, auditabilidade).

- **Engenheiro de Dados Pleno:** Atua na modelagem de dados, integração entre fontes heterogêneas (SharePoint, Miro, Power BI), definição de pipelines ETL e simulação de fluxos de dados. Fundamental para garantir a centralização, qualidade e interoperabilidade dos dados, além de preparar a base para futuras aplicações de IA.

- **Analista de Requisitos / PO:** Responsável por mapear, detalhar e validar requisitos funcionais e não funcionais junto aos stakeholders, além de documentar processos e apoiar a priorização de entregas. Garante alinhamento entre as necessidades do negócio e as soluções técnicas propostas.

- **Especialista DevOps (infra leve):** Foca na automação de ambientes de simulação, versionamento de artefatos, monitoramento e suporte à execução de testes de desempenho e segurança. Viabiliza a rápida iteração e validação dos mecanismos arquiteturais, mesmo sem deploy em produção.

&emsp;Essa configuração enxuta e sênior assegura eficiência, reduz overhead e maximiza a qualidade das entregas, alinhando-se ao escopo estratégico e técnico do projeto.

| Cargo                                 | Período   | Salário Mensal | Total (R$)   |
|----------------------------------------|-----------|----------------|--------------|
| Arquiteto de Software Sênior           | 2,5 meses | R$ 17.000      | R$ 42.500    |
| Engenheiro de Dados Pleno              | 2,5 meses | R$ 12.000      | R$ 30.000    |
| Analista de Requisitos / PO            | 2,5 meses | R$ 7.500       | R$ 18.750    |
| Especialista DevOps (infra leve)       | 2,5 meses | R$ 10.000      | R$ 25.000    |
| Gestor de Projetos (Project Manager)   | 2,5 meses | R$ 5.000       | R$ 12.500    |
| **Total**                              |           |                | **R$ 128.750** |


## 2. Licenças, Ferramentas e Simuladores

&emsp;As ferramentas selecionadas para esta fase do projeto refletem o foco em simulação, modelagem e validação arquitetural. A prioridade foi dada a soluções open-source e licenças essenciais para garantir produtividade, colaboração e precisão nas simulações dos Requisitos Não Funcionais (RNFs), especialmente para experimentos com Cadeias de Markov e integração de dados.

| Item                        | Qtde | Valor Mensal | Total 2,5 meses |
|-----------------------------|------|--------------|-----------------|
| PyCharm Pro                 | 1    | R$ 110,00    | R$ 275,00       |
| GitHub Pro (privado)        | 4    | R$ 115,50    | R$ 288,75       |
| Google Colab Pro            | 1    | R$ 109,90    | R$ 274,75       |
| Simuladores JMT / Python    | —    | Open-source  | R$ 0,00         |
| **Total Ferramentas**       |      |              | **R$ 838,50**   |

**Justificativa:**  
- O uso de PyCharm Pro e Google Colab Pro viabiliza o desenvolvimento e execução eficiente de simulações comportamentais e experimentos de RNFs, conforme detalhado na seção de simulação do Projeto.md.
- GitHub Pro (privado) garante versionamento seguro e colaboração entre os membros da equipe, alinhado à necessidade de rastreabilidade e controle de versões dos artefatos arquiteturais.
- Simuladores JMT e bibliotecas Python são open-source, reduzindo custos e permitindo flexibilidade para modelagem de cenários críticos, como recomendado na abordagem de validação arquitetural do projeto.


## 3. Infraestrutura Técnica

&emsp;Embora o objetivo desta fase seja a proposição e validação da arquitetura — e não o desenvolvimento funcional ou deploy em produção — a utilização de recursos de armazenamento em nuvem (como AWS S3) é relevante por diversos motivos arquiteturais:

- Simulação realista de fluxos e RNFs: Permite validar cenários de desempenho, segurança e rastreabilidade em ambientes que refletem a operação futura, inclusive testes de logging, versionamento e integração de dados.
- Modelagem de integração e interoperabilidade: Facilita a experimentação de APIs, pipelines ETL e mecanismos de auditoria, essenciais para garantir que a arquitetura proposta seja compatível com plataformas cloud e ferramentas corporativas.
- Documentação e reprodutibilidade: Garante que artefatos, logs e resultados de simulação fiquem centralizados, versionados e acessíveis para auditoria e revisão técnica.
- Preparação para escalabilidade: Antecipar requisitos de armazenamento, monitoramento e automação em nuvem permite que a arquitetura seja validada para cenários reais de crescimento e integração futura.

Portanto, mesmo sem desenvolvimento funcional, a infraestrutura em nuvem é fundamental para validar, documentar e garantir que a arquitetura proposta seja robusta, interoperável e pronta para futuras fases do projeto.

| Recurso                | Custo Mensal Estimado | Total (2,5 meses)      |
|------------------------|-----------------------|------------------------|
| AWS EC2 (2 instâncias médio porte, alta disponibilidade) | R$ 800               | R$ 2.000                |
| S3 Armazenamento (1 TB, redundância)           | R$ 150                 | R$ 375                  |
| CloudWatch Logging (monitoramento intensivo, 10.000 requisições/mês) | R$ 300                 | R$ 750                  |
| **Total Infraestrutura**                       |                       | **R$ 3.125,00**         |

**Observação:**  
Os valores refletem um cenário realista para um ambiente de simulação e validação arquitetural com 170 usuários e até 10.000 requisições mensais, considerando requisitos de disponibilidade, segurança e rastreabilidade compatíveis com o contexto do Metrô-SP.


## 4. Despesas Operacionais

&emsp;As despesas operacionais abrangem atividades essenciais para o controle, acompanhamento e qualidade das entregas durante a fase inicial do projeto. Essas atividades podem ser realizadas por um **Gestor de Projetos** (Project Manager), profissional responsável por coordenar a execução do cronograma, organizar reuniões técnicas, supervisionar a documentação e garantir a validação dos entregáveis junto aos stakeholders, assim como explicado no tópico de equipe Técnica.

| Item                                | Mensal  | Total (2,5 meses) |
|-------------------------------------|---------|-------------------|
| Gestão e Documentação Técnica       |         |                   |
| Reuniões Técnicas e Validação       | R$ 5.000| R$ 12.500         |
| Suporte e revisão de entregáveis    |         |         |
| **Total Operacional**               |         | **R$ 12.500,00**   |

## 4.1. Gastos de Manutenção (1 ano)

&emsp;Após a fase inicial, é fundamental considerar os custos de manutenção para garantir a continuidade do suporte técnico, atualizações de ferramentas, infraestrutura e eventuais ajustes em artefatos arquiteturais. A seguir, apresenta-se uma estimativa anual de gastos de manutenção, considerando uma equipe reduzida para suporte, renovação de licenças e operação mínima da infraestrutura, com base nos valores de infraestrutura já detalhados anteriormente.

| Item                                 | Qtde/Mês | Valor Mensal | Total Anual (R$) |
|--------------------------------------|----------|--------------|------------------|
| Suporte Técnico (20h/mês)            | 1        | R$ 2.500     | R$ 30.000        |
| Renovação PyCharm Pro                | 1        | R$ 110       | R$ 1.320         |
| Renovação GitHub Pro (privado)       | 4        | R$ 115,50    | R$ 5.544         |
| Renovação Google Colab Pro           | 1        | R$ 109,90    | R$ 1.318,80      |
| AWS EC2 (2 instâncias médio porte)   | 2        | R$ 800       | R$ 9.600         |
| S3 Armazenamento (1 TB)              | 1        | R$ 150       | R$ 1.800         |
| CloudWatch Logging                   | 1        | R$ 300       | R$ 3.600         |
| Gestão e Documentação Técnica        | 1        | R$ 500       | R$ 6.000         |
| **Total Anual de Manutenção**        |          |              | **R$ 59.183,80** |

**Observações:**
- Os valores de AWS EC2, S3 e CloudWatch refletem a mesma configuração utilizada na fase inicial, garantindo continuidade e compatibilidade com os requisitos arquiteturais validados.
- O suporte técnico contempla pequenas correções, esclarecimento de dúvidas e ajustes pontuais em artefatos.
- As licenças e infraestrutura são mantidas em níveis mínimos para garantir a continuidade e segurança dos dados.
- A gestão e documentação técnica asseguram a atualização dos registros e relatórios necessários para auditoria e compliance.

## 5. Impostos e Margem de Lucro

- **Regime Tributário:** Embora a alíquota inicial do Simples Nacional seja de **6%**, para empresas prestadoras de serviços esse valor pode chegar a aproximadamente **12%** devido à inclusão de impostos como **ISS** e **COFINS**. O percentual exato depende do tipo de serviço e da legislação municipal. Visando precisão neste trabalho, será considerado o cenário com maior imposto.
- **Margem de Lucro:** **20%**, considerando riscos técnicos, retrabalho em simulações e pesquisa de tecnologias.

## 6. Cálculo Consolidado e Conclusões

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
| **Total Final**         | **R$ 195.166,94**  |
| **Total Final + Contrato de manutenção de 1 ano** | **R$ 254.290,74**  |


&emsp;A presente proposta orçamentária foi desenhada para refletir, de maneira realista e estratégica, os custos e esforços necessários para a **fase de concepção e validação arquitetural** do sistema para o PMO do Metrô-SP. A margem de lucro de 20% foi planejada para cobrir riscos técnicos, eventuais retrabalhos e o esforço adicional de documentação exigido por clientes públicos, assegurando estabilidade financeira ao projeto. As decisões tomadas refletem trade-offs conscientes, como o uso de simulações reais para RNFs em vez de testes apenas documentais, a escolha por infraestrutura leve ao invés de cloud robusta desde o início, e a preferência por uma equipe sênior enxuta em vez de uma equipe júnior maior, visando eficiência técnica e menor overhead. A arquitetura validada nesta fase está preparada para futuras expansões, incluindo integrações com Microsoft 365, Power BI, IA Copilot e automações, sempre com garantias de segurança, escalabilidade e rastreabilidade. O orçamento proposto está alinhado ao grau de especialização e robustez das entregas, antecipando riscos técnicos e servindo como investimento estratégico para que as próximas decisões de desenvolvimento sejam fundamentadas em uma base sólida e comprovada. Caso validado, o projeto poderá evoluir para sustentação técnica contínua, integração real com Power BI, SharePoint e Azure, pipelines CI/CD com testes automatizados de RNFs e conformidade com LGPD, incluindo o uso de logs imutáveis para auditoria.
