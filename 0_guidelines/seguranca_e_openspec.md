# OpenSec — Especificação de Segurança

*Apresentação do Arquivo: Este documento estabelece as diretrizes e práticas obrigatórias de segurança para o projeto. Todo colaborador deve ler e aderir a estas especificações antes de realizar qualquer alteração no código. O não cumprimento destas regras pode expor o sistema a vulnerabilidades críticas.*

---

## Proteção de Credenciais

### Regras

1. **Nunca armazenar credenciais em código-fonte** — chaves de API, tokens, senhas e secrets devem residir exclusivamente em variáveis de ambiente (`.env`) ou serviços de gerenciamento de secrets (Vault, AWS Secrets Manager, etc.).

2. **Arquivo `.env` no `.gitignore`** — o arquivo `.env` **jamais** deve ser versionado. Manter um `.env.example` com os nomes das variáveis e valores placeholder para referência da equipe.

3. **Escopo mínimo de acesso** — cada serviço ou módulo deve utilizar a chave de menor privilégio necessária. Exemplo: usar `ANON_KEY` para autenticação pública e `SERVICE_ROLE_KEY` apenas para operações administrativas no banco.

4. **Rotação periódica de secrets** — tokens e chaves devem ser rotacionados conforme política definida (mínimo a cada 90 dias). Revogar credenciais imediatamente em caso de vazamento suspeito.

5. **Validação de secrets em tempo de build** — o sistema deve falhar explicitamente na inicialização se variáveis de ambiente obrigatórias estiverem ausentes, nunca cair em fallback silencioso.

### Checklist de Verificação

- [ ] `.env` está listado no `.gitignore`
- [ ] Nenhuma chave hardcoded em arquivos fonte (buscar por regex de secrets)
- [ ] `.env.example` documenta todas as variáveis necessárias
- [ ] Chave `SERVICE_ROLE` não é exposta ao front-end
- [ ] Tokens JWT possuem tempo de expiração configurado

---

## Anonimização de Dados

### Regras

1. **Logs nunca devem conter dados sensíveis** — informações como emails, CPFs, senhas (mesmo hasheadas), tokens JWT e dados de sessão não podem aparecer em logs de aplicação, erros ou requisições.

2. **Sanitização de saídas de erro** — respostas de API em produção nunca devem expor stack traces, queries SQL, detalhes de infraestrutura ou mensagens internas do banco de dados.

3. **Dados pessoais em ambiente de desenvolvimento** — utilizar dados fictícios (faker, seeders anonimizados) para testes locais. Jamais copiar dados de produção para ambientes não produtivos sem anonimização prévia.

4. **Mascaramento em interfaces** — dados sensíveis exibidos em dashboards ou logs administrativos devem ser parcialmente mascarados (ex.: `g***@email.com`, `***-1234`).

5. **Minimização de coleta** — coletar apenas os dados estritamente necessários para a operação do sistema. Revisar periodicamente quais campos são armazenados.

### Checklist de Verificação

- [ ] Middleware de erro retorna mensagens genéricas em produção (`NODE_ENV=production`)
- [ ] Logs de requisição não incluem body completo de endpoints sensíveis (login, cadastro)
- [ ] Console.log de desenvolvimento não vaza para produção
- [ ] Dados seedados são fictícios e não contêm informações reais
- [ ] Campos sensíveis são mascarados em respostas administrativas

---

## Código Seguro

### Regras

1. **Validação de entrada (Input Validation)** — toda entrada de usuário deve ser validada no servidor (nunca confiar apenas em validação client-side). Validar tipo, formato, tamanho e range de todos os parâmetros.

2. **Prevenção de Injeção** — utilizar consultas parametrizadas (Prepared Statements) ou ORMs que escapam inputs automaticamente. Nunca concatenar strings para montar queries SQL.

3. **Sanitização de saída (Output Encoding)** — dados originados do usuário devem ser sanitizados antes de renderização no front-end para prevenir XSS. Frameworks como React já oferecem escaping automático, mas cuidado com `dangerouslySetInnerHTML`.

4. **Autenticação e Autorização** — toda rota protegida deve validar o token JWT e verificar permissões de acesso ao recurso. Implementar Row-Level Security (RLS) no banco como camada adicional de defesa.

5. **Proteção CSRF** — endpoints que modificam estado devem exigir token CSRF ou utilizar cabeçalhos customizados que acionam preflight CORS.

6. **CORS restritivo** — configurar CORS para aceitar apenas origens confiáveis. Nunca usar `Access-Control-Allow-Origin: *` com credenciais.

7. **Dependências atualizadas** — executar `npm audit` periodicamente e manter pacotes atualizados. Remover dependências não utilizadas.

8. **HTTPS obrigatório** — todas as comunicações cliente-servidor e servidor-servidor devem usar HTTPS em produção.

### Checklist de Verificação

- [ ] Todas as rotas protegidas possuem middleware de autenticação
- [ ] RLS habilitada e policies configuradas no banco de dados
- [ ] Validação de entrada implementada em todos os endpoints
- [ ] CORS configurado com whitelist de origens
- [ ] `npm audit` executado e sem vulnerabilidades críticas
- [ ] Nenhum uso de `eval()`, `dangerouslySetInnerHTML` sem sanitização
- [ ] Headers de segurança HTTP configurados (Helmet ou equivalentes)

---

## Isolamento do Ambiente

### Regras

1. **Separação de ambientes** — desenvolvimento, homologação (staging) e produção devem ser ambientes completamente isolados, com bancos de dados, secrets e configurações independentes.

2. **Princípio do menor privilégio em infraestrutura** — containers, funções serverless e serviços devem rodar com o menor nível de permissão possível. Evitar execução como `root`.

3. **Segregação de rede** — serviços de backend que não precisam de acesso público à internet devem residir em redes privadas (VPC). Expor apenas APIs através de gateways ou balanceadores.

4. **Dependências externas** — bibliotecas e pacotes de terceiros devem ser auditados antes da inclusão. Preferir pacotes mantidos ativamente e com boa reputação na comunidade.

5. **Builds determinísticas** — o processo de build deve ser reprodutível e imutável. Utilizar lockfiles (`package-lock.json`, `yarn.lock`) versionados.

6. **Sanitização de ambiente local** — cada desenvolvedor deve possuir seu próprio ambiente isolado. Nunca compartilhar o mesmo banco de dados ou arquivo `.env` entre desenvolvedores.

7. **Configuração via ambiente** — toda configuração que varia entre ambientes deve ser injetada via variáveis de ambiente, nunca hardcoded em arquivos de configuração versionados.

### Checklist de Verificação

- [ ] `.env` é diferente para cada ambiente (dev, staging, prod)
- [ ] Banco de dados de desenvolvimento é isolado do de produção
- [ ] `package-lock.json` está versionado
- [ ] Serviços rodam com usuário não-root
- [ ] Nenhuma dependência desnecessária no `package.json`
- [ ] Variáveis de ambiente documentadas e validadas na inicialização

---

## Revisão e Auditoria

| Frequência   | Atividade                                      | Responsável |
|-------------|------------------------------------------------|-------------|
| Por commit  | Revisão de código com foco em segurança        | Revisor     |
| Semanal     | `npm audit` e atualização de dependências      | Tech Lead   |
| Mensal      | Rotação de credenciais e revisão de acessos    | DevOps      |
| Trimestral  | Penetration test e revisão completa de segurança| Sec Team   |

---

> **Versão**: 1.0.0 | **Última atualização**: 08/07/2026 | **Aprovado por**: Segurança
