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

- [1. Introdução](#1-introdução)
  - [1.1 Objetivo do Documento](#11-objetivo-do-documento)
- [2. Padrões de Codificação](#2-padrões-de-codificação)
  - [2.1 Naming Conventions](#21-naming-conventions)
  - [2.2 Formatação de Código](#22-formatação-de-código)
  - [2.3 Comentários e Documentação](#23-comentários-e-documentação)
- [3. Padrões de Projeto](#3-padrões-de-projeto)
  - [3.1 Design Patterns](#31-design-patterns)
  - [3.2 Arquitetura de Software](#32-arquitetura-de-software)
- [4. Práticas de Desenvolvimento](#4-práticas-de-desenvolvimento)
  - [4.1 Testes Automatizados](#41-testes-automatizados)
  - [4.2 Controle de Qualidade](#42-controle-de-qualidade)
- [5. Ferramentas e Tecnologias](#5-ferramentas-e-tecnologias)
  - [5.1 Ferramentas de Desenvolvimento](#51-ferramentas-de-desenvolvimento)
  - [5.2 Tecnologias e Frameworks](#52-tecnologias-e-frameworks)
- [6. Processos Ágeis e Rituais](#6-processos-ágeis-e-rituais)
  - [6.1 Metodologia Adotada](#61-metodologia-adotada)
  - [6.2 Rituais e Cerimônias](#62-rituais-e-cerimônias)
  - [6.3 Papéis e Responsabilidades](#63-papéis-e-responsabilidades)


# 1. Introdução
## 1.1 Objetivo do Documento

&emsp; Este documento apresenta os padrões de codificação e práticas de desenvolvimento para garantir a qualidade e a consistência do código. A adoção da padronização vai facilitar a manutenção futura, além de facilitar a legibilidade do código.

# 2. Padrões de Codificação
## 2.1 Naming Conventions

- Variáveis e Funções: Utilize camelCase
  - Exemplos:
    - `let userName = "John";`
    - `function calculateTotal() { ... }`

- Classes e Interfaces: Utilize PascalCase
  - Exemplos:
    - ```class UserProfile { ... }``` 
    - ```interface PaymentGateway { ... }```  

- Constantes: Utilize UPPER_CASE com underscores
  - Exemplo:
    - const MAX_USERS = 100; 

## 2.2 Formatação de Código

- Indentação: Utilize 2 espaços para indentação.
- Linhas: Mantenha o comprimento das linhas em até 80 caracteres.
- Chaves: Coloque chaves de abertura na mesma linha.
  - Exemplo:
    ```
    if (condition) {
        // código
    }
    ```

## 2.3 Comentários e Documentação

- Comentários de Linha: Use para explicar lógica complexa.
  - Exemplo: // Calcula o total com desconto

- Comentários de Bloco: Use para documentar funções e classes com JSDoc.
  - Exemplo: 
    ```
    /**
    * Calcula o total de um pedido.
    * @param {number} price - Preço do item.
    * @param {number} quantity - Quantidade do item.
    * @returns {number} Total calculado.
    */
    function calculateTotal(price, quantity) {
        return price * quantity;
    }
    ```

- Documentação da API
  - Utilizar SWAGGER para documentação da API a partir dos comentários do código.
  - Configure uma rota, como /api-docs, para que a documentação gerada pelo Swagger seja facilmente acessível aos desenvolvedores e stakeholders.

# 3. Padrões de Projeto
## 3.1 Design Patterns

Em processo de definição pela Equipe

## 3.2 Arquitetura de Software

- Utilize a Arquitetura de Três Camadas: Separe a lógica de negócios (Camada de Negócios), a interface do usuário (Camada de Apresentção) e o acesso aos dados (Camada de Dados).
  - Exemplo: Em uma aplicação Angular, utilize serviços para lógica de negócios, componentes para a interface e controladores para gerenciar a interação.

# 4. Práticas de Desenvolvimento
## 4.1 Testes Automatizados

- Testes Unitários: Utilize Jest para criar testes unitários
  - Exemplo:
    ```
    test('adiciona 1 + 2 para igualar 3', () => {
      expect(1 + 2).toBe(3);
    });
    ```

- Testes de Integração: Como sugestão, utilizar o Cypress para testes de integração.
  - Exemplo: Testar a interação entre componentes de frontend e backend.

- Testes end-to-end: Como sugestão, utilizar o Cypress para testes end-to-end. 
  - Exemplo: Testar um RF de ponta a ponta.

## 4.2 Controle de Qualidade

- Revisão de Código: Todos os commits devem ser revisados por pelo menos um outro desenvolvedor.

- Sugestão: Utilizar Copilot para análise de código JavaScript/TypeScript.

# 5. Ferramentas e Tecnologias
## 5.1 Ferramentas de Desenvolvimento

- Editor de Código: Utilize Visual Studio Code como editor padrão.

## 5.2 Tecnologias e Frameworks

Em processo de definição pela Equipe

# 6. Processos Ágeis e Rituais
## 6.1 Metodologia Adotada

&emsp; A equipe adota a abordagem Scrum adaptada às necessidades do projeto, com sprints de 2 semanas e cerimônias regulares para garantir a transparência e a melhoria contínua.

## 6.2 Rituais e Cerimônias

**Daily Stand-up**

| Campo | Descrição |
|-------|-----------|
| **Frequência** | Diária |
| **Duração** | 15 minutos |
| **Horário** | 14h |
| **Participantes** | Todos os membros da equipe |
| **Objetivo** | Compartilhar progresso, planejar o dia e identificar impedimentos |
| **Estrutura** | • O que fiz desde a última daily?<br>• O que vou fazer hoje?<br>• Há algum impedimento? |

**Sprint Planning**

| Campo | Descrição |
|-------|-----------|
| **Frequência** | A cada 2 semanas (início de cada sprint) |
| **Duração** | 2 horas |
| **Objetivo** | Definir o backlog da sprint e planejar as tarefas |
| **Entradas** | Product Backlog priorizado |
| **Saídas** | Sprint Backlog com tarefas detalhadas |

**Sprint Review**

| Campo | Descrição |
|-------|-----------|
| **Frequência** | A cada 2 semanas (final de cada sprint) |
| **Duração** | 2 horas |
| **Objetivo** | Demonstrar as funcionalidades concluídas e coletar feedback dos stakeholders (Parceiros) |
| **Participantes** | Todos os membros da equipe e stakeholders |

**Sprint Retrospective**

| Campo | Descrição |
|-------|-----------|
| **Frequência** | A cada 2 semanas (final de cada sprint review ou antes da sprint planning) |
| **Duração** | 2 horas |
| **Objetivo** | Refletir sobre o processo da sprint e identificar melhorias para as próximas sprints |
| **Participantes** | Todos os membros da equipe |

## 6.3 Papéis e Responsabilidades

| Cargo            | Responsabilidades                                                               |
|------------------|---------------------------------------------------------------------------------|
| **Desenvolvedores**  | • Participar das cerimônias ágeis<br>• Realizar code reviews<br>• Manter a qualidade do código |
| **Scrum Master**     | • Facilitar as cerimônias ágeis<br>• Remover impedimentos<br>• Garantir que o processo Scrum seja seguido |
| **Product Owner (PO)**    | • Definir e priorizar o backlog<br>• Esclarecer dúvidas sobre os requisitos<br>• Validar as funcionalidades implementadas |