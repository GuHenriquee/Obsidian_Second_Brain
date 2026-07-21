# Padrão Arquitetural Express — Aula 3 (Backend)

### 📂 Mapa de Pastas Atualizado

```text
backend/
├── src/
│   ├── index.js              # Entry point — inicia servidor na porta 3000
│   ├── app.js                # Configura Express + middlewares globais (CORS, json, rotas)
│   ├── config/
│   │   └── supabase.js       # Clientes Supabase: supabase (anon) + supabaseAdmin (service_role)
│   ├── middlewares/
│   │   └── authMiddleware.js  # Valida token JWT via supabase.auth.getUser()
│   ├── controllers/
│   │   ├── authController.js  # Login (signInWithPassword) e cadastro (signUp)
│   │   └── tarefaController.js # CRUD de tarefas com RLS (user_id)
│   └── routes/
│       ├── authRoutes.js      # POST /login, POST /cadastro (públicas)
│       └── tarefaRoutes.js    # GET/POST /tarefas, PUT/DELETE /tarefas/:id (protegidas)
├── migration.sql              # DDL da tabela tarefas (BIGSERIAL, UUID, RLS)
├── package.json               # Express 5, @supabase/supabase-js, cors, dotenv
└── .env                       # SUPABASE_URL, SUPABASE_ANON_KEY, SUPABASE_SERVICE_ROLE_KEY
```

### 🔹 Fluxo de Dados

```
Requisição HTTP
  ↓
Express Router (authRoutes / tarefaRoutes)
  ↓
Middleware (authMiddleware — valida JWT nas rotas protegidas)
  ↓
Controller (lógica de negócio + chamadas ao Supabase)
  ↓
Supabase Client (anon key p/ auth, service_role p/ banco)
```

### 🔹 Regras de Segurança

- `supabase` (anon key) usado apenas em `POST /login` e `POST /cadastro`
- `supabaseAdmin` (service role) usado em todas as operações de banco (`/tarefas`, `/perfil`)
- RLS habilitada na tabela `tarefas` com policy `auth.uid() = user_id`
- Token JWT validado em toda rota protegida via `requireAuth`
