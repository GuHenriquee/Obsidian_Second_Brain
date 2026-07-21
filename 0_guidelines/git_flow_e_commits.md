# 🛠️ Padrão de Git Flow e Commits

### 📝 Apresentação do Arquivo
*Unifica a forma como os 6 desenvolvedores interagem com o repositório. Garante histórico legível por humanos e IA, permitindo automação de changelogs e rastreamento de alterações por agente.*

## Estratégia de Branches

| Branch | Propósito |
| :--- | :--- |
| `main` | Produção — só merge via PR aprovado |
| `develop` | Integração — base para branches de feature |
| `feature/[nome]` | Nova funcionalidade (ex: `feature/login-jwt`) |
| `fix/[nome]` | Correção de bug (ex: `fix/modal-crud-error`) |
| `refactor/[nome]` | Refatoração sem mudança de comportamento |

## Template de Commit

```
<tipo>(<escopo>): <descrição curta em português no imperativo>

feat(auth): adiciona login com JWT
fix(todos): modal não fecha após erro de API
refactor(services): extrai fetch para api.js centralizado
docs(readme): atualiza instruções de setup
chore(deps): atualiza tailwindcss para v4.3
```

## Tipos de Commit

| Tipo | Quando usar |
| :--- | :--- |
| `feat` | Nova funcionalidade |
| `fix` | Correção de bug |
| `refactor` | Melhoria de código sem alterar comportamento |
| `docs` | Documentação |
| `style` | Formatação (espaços, vírgulas, lint) |
| `chore` | Tarefas de build, config, dependências |

## Regras

- Commits em português, mensagens no imperativo
- 1 commit = 1 responsabilidade lógica
- Nunca commitar secrets, `.env` ou `node_modules/`
