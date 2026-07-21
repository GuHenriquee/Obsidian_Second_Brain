# 🧠 Segundo Cérebro — Base de Conhecimento Corporativa (Domain-Driven Wiki)

### 📝 Apresentação do Arquivo
*Este documento é a porta de entrada da nossa Base de Conhecimento. Ele explica o que é este vault do Obsidian, como ele funciona mecanicamente e por que o time de 6 desenvolvedores deve usá-lo em vez de documentos soltos ou wikis tradicionais. Leia antes de abrir qualquer outra nota.*

---

## 1. O que é este vault?

É um diretório de arquivos Markdown (`.md`) organizado como um **Segundo Cérebro Corporativo** — um modelo de documentação chamado **Domain-Driven Wiki**. Diferente de um Google Docs ou Notion onde os documentos se acumulam sem estrutura, este vault segue regras rígidas de:

- **Isolamento por domínio** — cada projeto tem sua própria pasta autocontida
- **Indexação obrigatória** — todo erro catalogado tem uma linha em uma tabela README com wikilinks
- **Substituição de estado** — arquivos de arquitetura nunca acumulam histórico (o Git já faz isso)
- **Governança por IA** — o arquivo `padrao_documentacao_ia.md` dita como o OpenCode deve escrever, buscar e agir
- **Sistema multi-agente** — `opencodeinst.md` define 5 personas de IA (`@triagem`, `@opensec`, `@escrivao`, `@react`, `@node`)

A vault é versionável (pode viver junto com o código no Git) e sobrevive a trocas de ferramenta, formatações de máquina e rotatividade de equipe.

**Total:** 32 arquivos (27 de conteúdo + 5 de configuração do `.obsidian/`), sendo 22 arquivos `.md` com conteúdo semântico.

---

## 2. Por que usar este modelo?

### O problema que resolvemos

Em times de 6 desenvolvedores com múltiplos projetos, o conhecimento técnico se fragmenta em três lugares:

1. **Cabeças das pessoas** — conhecimento tribal que some quando alguém sai de férias ou da empresa
2. **Arquivos soltos** — `.md` em repositórios diferentes, sem indexação, impossíveis de encontrar depois de 3 meses
3. **Conversas no Slack/Discord** — somem em 90 dias no plano gratuito

Quando um bug ressurge 4 meses depois ou um dev novo entra no time, o custo de diagnóstico é **o mesmo da primeira vez** — ninguém lembra onde está a solução, se é que ela foi documentada.

### O que ganhamos com este modelo

| Antes | Depois |
|---|---|
| "Alguém lembra como resolveu aquele erro do Docker?" | Abrir `3_post_mortems/README.md` → clicar no link → copiar o comando |
| Dev novo leva 3 dias para rodar o projeto | Lê `0_guidelines/onboarding_infra.md` e sobe em 2 horas |
| IA gasta 15.000 tokens vasculhando código + notas soltas | IA gasta ~1.200 tokens: índice → arquivo específico → correção |
| Bug corrigido há 2 meses é reintroduzido | Postmortem catalogado impede regressão — a IA consulta antes de codar |
| 6 devs escrevendo commits em 6 estilos diferentes | Template de commit em `git_flow_e_commits.md` — histórico uniforme |
| Ninguém sabe quais serviços o sistema usa | `dependencias.md` lista todos — IA sabe o que quebra se o backend cair |

### A vantagem financeira no plano Go do OpenCode

No plano Go, cada sessão da IA tem uma **janela de contexto limitada**. Cada arquivo que a IA lê consome tokens dessa janela. Se a IA precisar abrir 15 arquivos para achar uma solução, a sessão pode estourar o limite e perder o fio da conversa.

Nossa arquitetura foi desenhada com **três camadas de economia de tokens**:

| Camada | Mecanismo | Redução |
|---|---|---|
| Isolamento por projeto | `1_projects/projeto_X/` só carrega arquivos daquele projeto | -75% de contexto |
| Triagem por índice | `README.md` com tabela → abrir só 1 arquivo, não 15 | -92% na busca |
| Substituição, não acumulação | `arquitetura.md` sempre tem ~1.500 tokens fixos | -90% em arquivos de arquitetura |

**Resultado prático:** uma sessão de diagnóstico de bug consome ~1.200 tokens em vez de 15.000+. Mais respostas da IA por sessão, menos sessões interrompidas por estouro de contexto.

---

## 3. Como a estrutura funciona

### A hierarquia de pastas como sistema de escopos (PARA Framework)

```
Cerebro_dev/
├── README.md                              ← você está aqui
│
├── 0_guidelines/                          ← PRINCÍPIOS — regras que governam TODOS os projetos e a IA
│   ├── padrao_documentacao_ia.md          ← conduta da IA: templates, protocolos, triagem inteligente
│   ├── padroes_codigo.md                  ← padrão arquitetural React (feature-based)
│   ├── code_review_e_estilo.md            ← checklist de Code Review + ferramentas (ESLint, Tailwind)
│   ├── git_flow_e_commits.md              ← estratégia de branches + template de commit
│   ├── onboarding_infra.md                ← setup do zero: Node, portas, troubleshooting
│   ├── opencodeinst.md                    ← orquestrador multi-agente: 5 personas via @tags
│   └── seguranca_e_openspec.md            ← especificação de segurança: credenciais, anonimização, auditoria
│
├── 1_projects/                            ← ARQUITETURA — um diretório por projeto, autocontido
│   ├── README.md                          ← sumário executivo com índex de projetos ativos
│   │
│   ├── aula3_frontend_react/              ← Frontend SPA (React 19 + Vite + Tailwind 4)
│   │   ├── arquitetura.md                 ← mapa de pastas + fluxo de dados (Component → Hook → Service → apiFetch)
│   │   ├── comandos_uteis.md              ← npm run dev/build/lint/preview
│   │   ├── contexto_negocio.md            ← o que o sistema faz, para quem, fluxo do usuário
│   │   ├── dependencias.md                ← serviços externos (backend, Supabase, Vite, portas)
│   │   ├── roadmap_dividas_tecnicas.md    ← tech debt + roadmap (token, testes, paginação)
│   │   ├── variaveis_ambiente.md          ← chaves .env sem expor secrets
│   │   └── post_mortems/                  ← catálogo de bugs do frontend
│   │       ├── README.md                  ← tabela índice com wikilinks
│   │       ├── erros_resolvidos.md        ← Bug: CRUD sem try/catch (resolvido)
│   │       ├── timeout_supabase.md        ← Bug: timeout Supabase (causa pendente)
│   │       └── memory_leak_node.md        ← Bug: memory leak Node (causa pendente)
│   │
│   └── aula3_backend_node/                ← API REST (Express 5 + Supabase)
│       ├── arquitetura.md                 ← mapa de pastas + fluxo (Router → Middleware → Controller → Supabase)
│       ├── comandos_uteis.md              ← npm install/dev/start
│       ├── dependencias.md                ← serviços externos (Supabase, Express, Node, portas)
│       ├── variaveis_ambiente.md          ← chaves .env do backend
│       └── post_mortems/                  ← catálogo de bugs do backend
│           ├── README.md                  ← tabela índice com wikilinks
│           └── supabase_keepalive_timeout.md ← Bug: 504 timeout por falta de keepAlive (resolvido)
│
├── 2_runbooks/                            ← RUNBOOKS — procedimentos operacionais globais
│   └── README.md                          ← índice (vazio — aguardando time preencher)
│
└── 3_post_mortems/                        ← APRENDIZADOS — falhas globais de infraestrutura
    └── README.md                          ← índice (vazio — aguardando falhas cross-projeto)
```

### O que cada camada faz

**`0_guidelines/` — O cérebro que governa a IA**

O arquivo central é o `padrao_documentacao_ia.md`. Ele define 7 regras que o OpenCode segue antes de qualquer ação:

| Seção | O que define |
|---|---|
| 1. Template de Arquitetura | Como documentar mudanças — sempre substituir, nunca acumular |
| 2. Protocolo de PostMortems | Como registrar bugs locais e globais + obrigação de atualizar índice |
| 3. Conduta da IA | Proibido criar histórico, usar bullet points, snake_case rigoroso |
| 4. Escopo de Comandos | Comandos de projeto NUNCA no `2_runbooks/` global |
| 5. Filtro de Relevância | Só documentar erros que levaram >15 min para resolver |
| 6. Triagem Inteligente | Ler índice primeiro, abrir só o arquivo certo, proibido varrer pastas |
| 7. Arquivamento | Projetos descontinuados vão para `1_projects/_archived/` |

**`opencodeinst.md` — Sistema multi-agente (Orquestrador)**

Define 5 personas de IA acionadas por `@tags` no chat:

| Tag | Persona | Função |
|---|---|---|
| `@triagem` | Triage & Diagnostic | Leitura-only de post_mortems para diagnóstico |
| `@opensec` | Security Auditor | Verifica compliance com `seguranca_e_openspec.md` |
| `@escrivao` | Documentation Scribe | Cria/atualiza `.md` conforme `padrao_documentacao_ia.md` |
| `@react` | Frontend Engineer | React/Vite/Tailwind, arquitetura feature-based |
| `@node` | Backend Engineer | Node/Express, try/catch, validação, camadas |

**`seguranca_e_openspec.md` — Especificação de segurança**

5 seções com regras e checklists: proteção de credenciais, anonimização de dados, código seguro (validação, prepared statements, JWT + RLS, CORS), isolamento de ambientes, e cronograma de auditoria (diário/semanal/mensal/trimestral).

---

**`1_projects/` — Isolamento que economiza tokens**

Cada projeto é uma ilha autocontida. A IA que está trabalhando no `aula3_frontend_react` nunca carrega arquivos do backend. Isso corta 75% do consumo de contexto em setups multi-projeto.

No overview temos **2 projetos ativos**:
| Projeto | Stack | Status |
|---|---|---|
| `aula3_frontend_react` | React 19 + Vite + Tailwind 4 | Ativo |
| `aula3_backend_node` | Express 5 + Supabase (PostgreSQL) | Ativo |

**`post_mortems/README.md`** — O índice que transforma busca O(n) em O(1)

Este é o mecanismo mais importante. Em vez de a IA abrir 15 arquivos de erro para achar um match, ela lê 1 tabela de ~400 tokens, encontra a linha com o sintoma correspondente e abre apenas o arquivo linkado. **Redução de 92% no custo de busca.**

**`3_post_mortems/`** — Falhas que afetam todos

Enquanto `post_mortems/` dentro de cada projeto contém bugs de código, `3_post_mortems/` contém falhas de ambiente (Docker, Git, AWS). A separação garante que um dev resolvendo bug de React não perca tempo lendo sobre configuração de container.

Atualmente temos **4 post_mortems catalogados** (2 resolvidos, 2 pendentes de causa/solução).

---

### O fluxo completo de uma sessão da IA

```
1. Você reporta: "O modal não fecha quando clico em Salvar"

2. IA lê padrao_documentacao_ia.md → seção 6 (Triagem Inteligente):
   → É bug de projeto → ler post_mortems/README.md

3. IA lê README.md (~400 tokens):
   → Encontra: [[erros_resolvidos]] | Modal não fechava após erro na API

4. IA abre só esse arquivo (~500 tokens):
   → Solução: try/catch + handleUnauthorized no useTodos.js

5. IA aplica a correção

Custo total: ~1.200 tokens
Sem a arquitetura: ~15.000 tokens
```

---

## 4. O tripé: IA + Time + Vault

Este modelo não é sobre documentar para ninguém ler — **é sobre programar o comportamento da IA que vai ler antes de cada ação.**

```
    ┌──────────┐
    │   TIME   │  ← 6 devs escrevem seguindo os templates
    │  (6 devs)│
    └────┬─────┘
         │ alimenta
         ▼
    ┌──────────┐
    │  VAULT   │  ← conhecimento indexado, isolado, versionado
    │ (Obsidian)│
    └────┬─────┘
         │ consulta antes de agir
         ▼
    ┌──────────┐
    │ OPENCODE │  ← IA lê índice → abre arquivo certo → aplica no código
    │ (IA)     │
    └────┬─────┘
         │ resolve
         ▼
    ┌──────────┐
    │  CÓDIGO  │  ← bugs corrigidos, features implementadas, sem regressão
    └──────────┘
```

O time alimenta a vault com conhecimento estruturado. A IA consulta a vault antes de cada ação, economizando tokens e evitando regressões. O código melhora. Novos bugs geram novos postmortems que alimentam a vault. **O ciclo se retroalimenta.**

---

## 5. Comece por aqui

- **Dev novo no time:** leia `0_guidelines/onboarding_infra.md` e `0_guidelines/git_flow_e_commits.md`
- **Vai codar no frontend:** leia `1_projects/aula3_frontend_react/arquitetura.md` e `contexto_negocio.md`
- **Vai codar no backend:** leia `1_projects/aula3_backend_node/arquitetura.md`
- **Encontrou um erro:** consulte `1_projects/aula3_frontend_react/post_mortems/README.md` (frontend) ou `1_projects/aula3_backend_node/post_mortems/README.md` (backend)
- **Resolveu um erro (>15 min):** execute o Protocolo de PostMortems (seção 2 do `padrao_documentacao_ia.md`)
- **Precisa de ajuda da IA com segurança:** use `@opensec` no chat
- **Precisa documentar algo:** use `@escrivao` no chat
- **OpenCode vai agir:** ele já lê `padrao_documentacao_ia.md` automaticamente — você só precisa relatar o problema
