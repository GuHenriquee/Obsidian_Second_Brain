# Padrao Arquitetural Express — GastoTech (Backend)

> **Status:** Atualizado em Jul/2026 — Fase 2 concluida: Metas, Investimentos, Score, Insights, Extrato, Faturas, Notificacoes.

### Mapa de Pastas Atualizado

```text
src/
├── index.js                    # Entry point — inicia servidor na porta 3000
├── app.js                      # Configura Express + middlewares globais (CORS, helmet, json, rate-limit, 10 rotas)
├── config/
│   └── supabase.js             # Clientes Supabase: supabase (anon) + supabaseAdmin (service_role)
├── middlewares/
│   └── authMiddleware.js       # Valida token JWT via supabase.auth.getUser()
├── controllers/
│   ├── authController.js       # Login, cadastro (cria Conta Principal), recuperar senha
│   ├── transacaoController.js  # CRUD transacoes, paginacao, filtros, JOIN contas, busca, comparativo, extrato
│   ├── contaController.js      # CRUD contas (inclui ContaPrincipal virtual + migracao ao desativar)
│   ├── orcamentoController.js  # CRUD orcamentos mensais com gasto/percentual
│   ├── transferenciaController.js # CRUD transferencias entre contas
│   ├── recorrenciaController.js   # CRUD lancamentos recorrentes
│   ├── metaController.js       # CRUD metas financeiras + depositar
│   ├── investimentoController.js  # CRUD investimentos + dividendos
│   ├── faturaController.js     # CRUD faturas + transacao parcelada
│   ├── scoreController.js      # Score financeiro, insights, notificacoes
│   └── relatorioController.js  # Geracao de PDF mensal com PDFKit
├── services/
│   ├── authService.js          # Regras de autenticacao (login, recuperar senha)
│   └── transacaoService.js     # validarTransacao + verificarSaldo + verificarSaldoPorConta
├── routes/
│   ├── authRoutes.js           # POST login, cadastro, recuperar-senha (rate-limited)
│   ├── transacaoRoutes.js      # CRUD /api/transacoes + resumo + comparativo + extrato + busca
│   ├── contaRoutes.js          # CRUD /api/contas (contas + ContaPrincipal virtual + credito)
│   ├── orcamentoRoutes.js      # CRUD /api/orcamentos
│   ├── transferenciaRoutes.js  # GET/POST /api/transferencias
│   ├── recorrenciaRoutes.js    # CRUD /api/recorrencias
│   ├── metaRoutes.js           # CRUD /api/metas + depositar
│   ├── investimentoRoutes.js   # CRUD /api/investimentos + dividendos
│   ├── faturaRoutes.js         # CRUD /api/faturas + transacao-parcelada
│   └── scoreRoutes.js          # GET /api/score, /api/insights, /api/notificacoes
├── validators/
│   ├── authSchema.js           # Zod: loginSchema, cadastroSchema, recuperarSenhaSchema
│   ├── transacaoSchema.js      # Zod: transacao, update, filtro (inc. q para busca)
│   ├── transferenciaSchema.js  # Zod: transferencia
│   ├── recorrenciaSchema.js    # Zod: recorrencia + update
│   ├── metaSchema.js           # Zod: meta + update
│   ├── investimentoSchema.js   # Zod: investimento + update + dividendo
│   └── faturaSchema.js         # Zod: fatura + update + transacaoParcelada
└── __tests__/
    ├── authService.test.js     # Testes unitarios dos schemas de auth
    └── transacaoService.test.js # Testes unitarios da validacao de transacoes
```

### Novas Rotas — Fase 2

| Rota | Metodo | Descricao |
|------|--------|-----------|
| `/api/metas` | GET/POST | Listar/criar metas financeiras |
| `/api/metas/:id` | PUT/DELETE | Atualizar/remover meta |
| `/api/metas/:id/depositar` | POST | Depositar valor na meta |
| `/api/investimentos` | GET/POST | Listar/criar investimentos (com rentabilidade) |
| `/api/investimentos/:id` | PUT/DELETE | Atualizar/remover investimento |
| `/api/investimentos/dividendos` | GET/POST | Listar/criar dividendos |
| `/api/faturas` | GET/POST | Listar/criar faturas de cartao |
| `/api/faturas/:id` | PUT | Atualizar fatura |
| `/api/faturas/transacao-parcelada` | POST | Criar transacao com N parcelas |
| `/api/score` | GET | Score financeiro 0-1000 + classificacao |
| `/api/insights` | GET | Insights inteligentes (variacao >20%) |
| `/api/notificacoes` | GET | Listar notificacoes |
| `/api/notificacoes/:id/lida` | PUT | Marcar notificacao como lida |
| `/api/transacoes/extrato` | GET | Extrato mensal (saldo anterior + periodo) |

### Conta Controller — Logica de Desativacao

Ao desativar uma conta (`ativa = false`):
1. Encontra a Conta Principal do usuario
2. Migra todas as transacoes para ela
3. Migra todas as transferencias (origem e destino) para ela
4. Remove orcamentos vinculados
5. So entao desativa a conta

### Score Financeiro — Formula

- **Poupanca** (300pts): taxa de economia do mes (guardado / renda * 300)
- **Orcamento** (250pts): aderencia aos limites de categoria
- **Saldo** (250pts): proporcao saldo / entradas
- **Metas** (200pts): % de metas concluidas
- **Total**: 0-1000, classificacao: Critico/Atencao/Regular/Bom/Excelente

### Migrations

| Arquivo | Conteudo |
|---------|----------|
| `migration.sql` | V1: tabela transacoes + calcular_saldo |
| `migration_v2.sql` | V2: tabelas contas, orcamentos, transferencias |
| `migration_v3.sql` | V3: conta_id obrigatorio em orcamentos |
| `migration_v4.sql` | V4: recorrencias + tipo credito em contas |
| `migration_v5.sql` | V5: metas, faturas, investimentos, dividendos, rateios, notificacoes |

### Regras de Seguranca

- `supabase` (anon key) usado apenas em rotas de auth
- `supabaseAdmin` (service role) usado em operacoes de banco
- RLS habilitada em todas as tabelas com policy `auth.uid() = user_id`
- Rate limiting (10 req/15min) nas rotas publicas de auth
- Token JWT validado em toda rota protegida via `requireAuth`
- Validacao Zod em todos os controllers
- Tratamento centralizado de erros com middleware global em `app.js`

### Stack Tecnica

| Camada | Tecnologia |
| :--- | :--- |
| Runtime | Node.js >= 22 (ESM) |
| Framework | Express 5 |
| Database | PostgreSQL via Supabase |
| Auth | Supabase Auth (JWT) |
| Validacao | Zod |
| PDF | PDFKit |
| Seguranca | Helmet, CORS, Rate Limit |
| Testes | Vitest + Supertest |
