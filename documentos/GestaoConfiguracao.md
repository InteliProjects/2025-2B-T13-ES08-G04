<table>
  <tr>
    <td><a href="https://www.metro.sp.gov.br/"><img src="img/logo-metrosp.png" alt="Metro SP" width="40%" border="0"></a></td>
    <td>
      <a href="https://www.inteli.edu.br/"><img src="img/logo-Inteli.png" alt="Inteli - Instituto de Tecnologia e Liderança" border="0"></a>
    </td>
  </tr>
</table>

# Nome do Projeto: Sistema de Gestão de Estações Metro SP

## Nome do Grupo: Tucuruvi

## Integrantes:

- <a href="https://www.linkedin.com/in/karine-victoria/">Karine Paixão</a>
- <a href="https://www.linkedin.com/in/marlos-do-carmo-guedes-366987250/">Marlos Guedes</a>
- <a href="https://www.linkedin.com/in/natalycunha/">Nataly Cunha</a>
- <a href="https://www.linkedin.com/in/otavio-vasc/">Otávio Vasconcelos</a>
- <a href="https://www.linkedin.com/in/rafaelbarbosa-dev/">Rafael Barbosa</a>
- <a href="https://www.linkedin.com/in/rafael-furtado-victor-dos-santos/">Rafael Furtado</a>
- <a href="https://www.linkedin.com/in/renan-reis1907/">Renan Reis</a>

# Sumário

- [1. Introdução](#1-introdução)
  - [1.1 Objetivo do Documento](#11-objetivo-do-documento)
- [2. Política de Branches](#2-política-de-branches)
  - [2.1 Visão Geral do Gitflow](#21-visão-geral-do-gitflow)
  - [2.2 Estrutura de Branches](#22-estrutura-de-branches)
  - [2.3 Diretrizes de Uso das Branches](#23-diretrizes-de-uso-das-branches)
- [3. Políticas de Commit](#3-políticas-de-commit)
- [4. Política de Push e Pull Requests](#4-política-de-push-e-pull-requests)
- [5. Infraestrutura como Código](#5-infraestrutura-como-código)
- [6. Gestão de Arquivos Sensíveis](#6-gestao-de-arquivos-sensiveis)
- [7. Política de Rollback](#7-política-de-rollback)
- [8. Registro de Variáveis de Ambiente](#8-registro-de-variáveis-de-ambiente)
- [Referências](#referências)

# 1. Introdução

&emsp; Este documento descreve as práticas, convenções e regras que a equipe Estação Tucuruvi seguirá para garantir consistência, qualidade e segurança no fluxo de trabalho com Git e gestão de configuração.

## 1.1 Objetivo do Documento

&emsp; Estabelecer diretrizes claras para utilização de boas práticas no desenvolvimento de software, visando organização, rastreabilidade e qualidade do código. Este documento serve como guia obrigatório para todos os membros da equipe.

# 2. Política de Branches

&emsp; A política de branches é fundamental para manter o código organizado e versionado. O modelo adotado será o Gitflow.

## 2.1 Visão Geral do Gitflow

&emsp; O Gitflow é um modelo de ramificação que define uma estrutura rigorosa de branches projetada em torno do lançamento do projeto. Ele fornece um framework robusto para gerenciar projetos maiores, permitindo desenvolvimento paralelo, releases organizados e correções emergenciais sem comprometer o código em produção.

## 2.2 Estrutura de Branches

- **main**: código pronto para produção (estável)
- **develop**: integração contínua das novas funcionalidades (branch de desenvolvimento principal)
- **feat/[nome-da-feature]**: desenvolvimento de novas funcionalidades
- **fix/[nome-do-bug]**: correção de bugs identificados durante o desenvolvimento
- **docs/[nome-do-docs]**: criação ou atualização de documentação
- **release/[versão]**: preparação e testes finais para lançamento de versão
- **hotfix/[nome-do-hotfix]**: correções urgentes de bugs críticos em produção

### Exemplo de Nomenclatura:

```
feat/dashboard-novo
feat/login-authentication
fix/corrige-calculo-pagamento
docs/api-documentation
release/v1.2.0
hotfix/security-patch
```

## 2.3 Diretrizes de Uso das Branches

### Regras Obrigatórias:
- *Features e Bugfixes* sempre criados a partir de develop
- *Hotfixes* sempre criados a partir de main
- *Commits diretos* em main e develop são *PROIBIDOS*
- *Toda integração* deve ocorrer via Pull Request
- *Branches devem ser deletadas* após merge aprovado
- *Nome das branches* deve ser descritivo e em kebab-case (palavras-minusculas-separadas-por-hifen)

### Fluxo de Trabalho:
1. Criar branch a partir de develop (ou main para hotfix)
2. Desenvolver e fazer commits seguindo o padrão
3. Abrir Pull Request para revisão
4. Aguardar aprovação de pelo menos 1 membro
5. Realizar merge e deletar branch

# 3. Políticas de Commit

&emsp; Utilizamos o padrão *Conventional Commits* para manter o histórico de commits organizado e legível.

## 3.1 Formato Padrão

```
<tipo>: <mensagem curta>

<descrição detalhada opcional>

<rodapé opcional>
```

## 3.2 Tipos de Commit

| Tipo | Descrição | Exemplo |
|------|-----------|---------|
| *feat* | Nova funcionalidade | feat: Dashboard novo |
| *fix* | Correção de bug | fix: bug no cálculo de pagamento |
| *docs* | Alteração em documentação | docs: atualizar guia de instalação |
| *style* | Formatação (sem mudança de lógica) | style: ajustar padding dos botões |
| *refactor* | Refatoração sem alterar comportamento | refactor: simplificar controller de usuário |
| *test* | Adição ou correção de testes | test: adicionar testes de login |
| *chore* | Tarefas de manutenção | chore: atualizar dependências |
| *perf* | Melhoria de performance | perf: otimizar consultas do banco |

### Regras Importantes:
- *Formato:* `<tipo>: <mensagem>` (sem parênteses para escopo)
- *Evitar:* Mensagens vagas como "fix", "update", "changes"
- *Proibido:* Uso de emojis nas mensagens
- *Proibido:* Commits muito grandes com múltiplas alterações
- *Obrigatório:* Usar português nas mensagens
- *Obrigatório:* Realizar commits frequentes (diários) para facilitar o rastreamento

### Exemplos Corretos:
```
feat: Dashboard novo
fix: bug no cálculo de pagamento
docs: atualizar documentação da API
style: ajustar layout dos botões
refactor: simplificar lógica de autenticação
test: adicionar testes para login
chore: atualizar dependências
perf: otimizar consultas do banco de dados
```

# 4. Política de Push e Pull Requests

## 4.1 Regras de Push

- *Push direto* em main e develop é *PROIBIDO*
- Sempre trabalhar em branches de feature/bugfix/docs
- Fazer push regularmente para evitar perda de trabalho

## 4.2 Processo de Pull Request

### Critérios de Aprovação:
- O pull request deve ser revisado por, no mínimo, **uma pessoa**
- A revisão de código deve considerar:
  - ✅ Está funcional e resolve o problema proposto
  - ✅ Passou em todos os testes automatizados
  - ✅ Cobertura mínima de testes (60% ou mais)
  - ✅ Verificação de boas práticas de código
  - ✅ Não introduz duplicidade de código
  - ✅ Segue os padrões de commit estabelecidos

### Template de Pull Request:

```markdown
## Descrição
Descreva sucintamente o que foi feito

## Tipo de Mudança
- [ ] feat: Nova funcionalidade
- [ ] fix: Correção de bug
- [ ] docs: Apenas documentação
- [ ] style: Formatação, espaços, etc (sem mudança no código)
- [ ] refactor: Refatoração de código
- [ ] perf: Melhoria de performance
- [ ] test: Adição ou correção de testes
- [ ] chore: Atualizações em build, ferramentas ou tarefas auxiliares

## Como Testar (se necessário)
Passos para validar as mudanças
```

### Responsabilidades:
- **Scrum Master**: Responsável por subir os artefatos para a MAIN ao final da Sprint
- **Desenvolvedores**: Após aprovação, realizar merge e deletar branch


# 5. Infraestrutura como Código

&emsp; A infraestrutura do projeto será gerenciada através de *Docker*, garantindo consistência entre ambientes de desenvolvimento, teste e produção.

## 5.1 Arquivos Obrigatórios

### Dockerfile
```dockerfile
# Exemplo de estrutura
FROM node:18-alpine
WORKDIR /app
COPY package*.json ./
RUN npm ci --only=production
COPY . .
EXPOSE 3000
CMD ["npm", "start"]
```

### docker-compose.yml
```yaml
version: '3.8'
services:
  app:
    build: .
    ports:
      - "3000:3000"
    environment:
      - NODE_ENV=production
    depends_on:
      - db
  db:
    image: postgres:13
    environment:
      POSTGRES_DB: myapp
      POSTGRES_USER: user
      POSTGRES_PASSWORD: password
    volumes:
      - postgres_data:/var/lib/postgresql/data

volumes:
  postgres_data:
```

### .dockerignore
```dockerignore
node_modules
npm-debug.log
.git
.gitignore
README.md
.env
.nyc_output
coverage
.nyc_output
.coverage
```

## 5.2 Regras de Implementação

- **Uso obrigatório** de Docker para padronizar ambientes
- **Cada serviço** deve ter seu próprio Dockerfile customizável
- **Docker Compose** deve funcionar com um único comando: `docker-compose up`
- **Arquivos obrigatórios** na raiz do repositório:
  - `Dockerfile` para build de aplicações
  - `.dockerignore` para excluir arquivos desnecessários
  - `docker-compose.yml` para orquestrar serviços

# 6. Gestão de Arquivos Sensíveis

## 6.1 Regras de Segurança

**NUNCA commitar:**
- Credenciais (usuários, senhas, tokens)
- Chaves de API
- Certificados SSL/TLS
- Dados pessoais ou sensíveis
- Arquivos de configuração com dados reais

## 6.2 Arquivo .gitignore

&emsp; Manter atualizado o arquivo `.gitignore` para bloquear arquivos sensíveis:

```gitignore
# Variáveis de ambiente
.env
.env.local
.env.development
.env.production

# Dependências
node_modules/
venv/
__pycache__/

# Arquivos de build
dist/
build/
*.log

# IDEs
.vscode/
.idea/

# Dados sensíveis
*.pem
*.key
secrets/
```

## 6.3 Variáveis de Ambiente

### Estrutura de Arquivos:
- **`.env.example`**: Template commitado no repositório (sem valores sensíveis)
- **`.env.local`**: Ambiente local do desenvolvedor (não commitado)
- **`.env.development`**: Ambiente de desenvolvimento (não commitado)
- **`.env.production`**: Ambiente de produção (não commitado)

# 7. Política de Rollback

&emsp; Em caso de problemas críticos em produção, seguir o procedimento de rollback para restaurar a versão estável anterior.

## 7.1 Procedimento de Rollback

### Passos Obrigatórios:
1. **Identificar** rapidamente a versão estável anterior (tag/release/commit)
2. **Criar** uma branch/selecionar a tag da versão a ser restaurada
3. **Realizar** o deploy dessa versão, conforme procedimento do time
4. **Comunicar** o time e stakeholders sobre a reversão
5. **Documentar** o incidente e as ações tomadas

### Comandos Git para Rollback:
```bash
# Identificar a versão estável anterior
git log --oneline

# Criar branch de rollback
git checkout -b rollback/emergency-fix <commit-hash>

# Realizar rollback
git revert <commit-hash>
```

### Documentação:
- Manter procedimentos registrados no repositório (ex: `docs/rollback.md`)
- Registrar todos os rollbacks realizados com justificativa

# 8. Registro de Variáveis de Ambiente

&emsp; Manter documentação clara e atualizada de todas as variáveis de ambiente utilizadas no projeto.

## 8.1 Arquivo .env.example

&emsp; Este arquivo deve ser commitado no repositório e servir como template para configuração local:

```env
# DATABASE CONFIGURATION
DB_HOST=localhost                    # Endereço do servidor de banco de dados
DB_PORT=5432                         # Porta do banco de dados
DB_NAME=myapp_db                     # Nome do banco de dados
DB_USER=                             # Usuário do banco (NÃO COMMITAR VALOR REAL)
DB_PASSWORD=                         # Senha do banco (NÃO COMMITAR VALOR REAL)

# API CONFIGURATION
API_KEY=                             # Chave da API externa (NÃO COMMITAR VALOR REAL)
API_URL=https://api.example.com      # URL base da API

# SECURITY
SECRET_KEY=                          # Chave secreta para JWT (NÃO COMMITAR VALOR REAL)
JWT_EXPIRES_IN=24h                   # Tempo de expiração do JWT

# ENVIRONMENT
NODE_ENV=development                 # Ambiente de execução (development/production)
PORT=3000                            # Porta do servidor
```

## 8.2 Regras de Configuração

- **Obrigatório**: Manter arquivo `.env.example` sempre atualizado
- **Proibido**: Commitar arquivos `.env` com valores reais
- **Obrigatório**: Documentar todas as variáveis com comentários explicativos
- **Obrigatório**: Todos os membros devem usar o exemplo para criar seus arquivos locais

# Referências

- [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/)  
- [GitFlow](https://nvie.com/posts/a-successful-git-branching-model/)  
- [Docker Docs](https://docs.docker.com/)  
- [Gitignore Docs](https://git-scm.com/docs/gitignore)  
- [GitHub Pull Request Templates](https://docs.github.com/en/communities/using-templates-to-encourage-useful-issues-and-pull-requests/creating-a-pull-request-template-for-your-repository)
- [Best Practices for Rollbacks](https://www.atlassian.com/continuous-delivery/principles/rollback-strategies)
- [12 Factor App: Config](https://12factor.net/config)
- [Docker Best Practices](https://docs.docker.com/develop/develop-images/dockerfile_best-practices/)
- [Gitignore.io](https://www.toptal.com/developers/gitignore/) - Gerador de .gitignore para diferentes stacks
- [Handling Secrets in Git](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/creating-and-storing-encrypted-secrets)

---
