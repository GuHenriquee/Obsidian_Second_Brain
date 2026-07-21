# Padrao Arquitetural React — GastoTech (Frontend)

Aplica a [[padroes_codigo]] no projeto `gastotech_frontend`.

> **Status:** Atualizado em Jul/2026 — Tema claro premium, sidebar navegacao, Lucide icons, design sistema ambar, Fase 2 concluida.

### Mapa de Pastas Atualizado

```text
src/
├── main.jsx                    # Entry point — ReactDOM.createRoot + BrowserRouter + AuthProvider
├── App.jsx                     # Router provider + auth gate + AppLayout wrapper
├── index.css                   # Tailwind v4 + gradientes decorativos + scrollbar custom
├── components/                 # Componentes reutilizaveis
│   ├── AppLayout.jsx           # Layout global: Sidebar + TopBar + conteudo
│   ├── Sidebar.jsx             # Sidemenu fixo com logo + 9 itens de navegacao
│   ├── Button.jsx              # Botao com variants (primary/danger/ghost) [ambar]
│   ├── Card.jsx                # Card com acento de cor na borda esquerda
│   ├── Input.jsx               # Input estilizado com estado de erro
│   ├── Modal.jsx               # Modal com backdrop blur + Escape
│   ├── Skeleton.jsx            # Placeholder pulsante para loading
│   ├── TransactionTable.jsx    # Tabela com coluna Conta, busca, 4 estados
│   └── ConfirmCancelModal.jsx  # Modal de confirmacao de cancelamento
├── contexts/
│   └── AuthContext.jsx         # Estado global de auth (token, login, logout, cadastro)
├── features/
│   ├── auth/
│   │   ├── hooks/useAuth.js
│   │   └── pages/ (LoginPage, CadastroPage, RecuperarSenhaPage)
│   ├── transacoes/
│   │   ├── components/
│   │   │   ├── TransactionForm.jsx    # Form com select de Conta (conta_id)
│   │   │   ├── KpiCard.jsx            # Card KPI com Lucide icon + variacao
│   │   │   ├── RecentTransactions.jsx # Lista vertical com icone por categoria
│   │   │   ├── ExpenseChart.jsx       # Grafico area (Line + Filler) Chart.js
│   │   │   └── BudgetGoals.jsx        # Painel de metas com barras finas
│   │   ├── hooks/useTransacoes.js
│   │   └── pages/ (HomePage, DashboardPage, TransacoesPage)
│   ├── contas/                 # [NOVO — Fase 0]
│   │   ├── hooks/useContas.js
│   │   ├── components/ (ContaCard.jsx, ContaForm.jsx)
│   │   └── pages/ (ContasPage.jsx)
│   ├── orcamentos/             # [NOVO — Fase 0]
│   │   ├── hooks/useOrcamentos.js
│   │   ├── components/ (OrcamentoProgressBar.jsx, OrcamentoForm.jsx)
│   │   └── pages/ (OrcamentosPage.jsx)
│   ├── transferencias/         # [NOVO — Fase 0]
│   │   ├── hooks/useTransferencias.js
│   │   ├── components/TransferenciaForm.jsx
│   │   └── pages/TransferenciasPage.jsx
│   ├── recorrencias/           # [NOVO — Fase 1]
│   │   ├── hooks/useRecorrencias.js
│   │   ├── components/RecorrenciaForm.jsx
│   │   └── pages/RecorrenciasPage.jsx
│   ├── metas/                  # [NOVO — Fase 2]
│   │   ├── hooks/useMetas.js
│   │   └── pages/MetasPage.jsx
│   └── investimentos/          # [NOVO — Fase 2]
│       ├── hooks/useInvestimentos.js
│       └── pages/InvestimentosPage.jsx
├── services/
│   ├── authService.js          # login() e cadastro() via POST
│   ├── transacaoService.js     # CRUD de transacoes via /api/transacoes
│   ├── contaService.js         # CRUD contas via /api/contas
│   ├── orcamentoService.js     # CRUD orcamentos via /api/orcamentos
│   ├── transferenciaService.js # CRUD transferencias via /api/transferencias
│   ├── recorrenciaService.js   # CRUD recorrencias via /api/recorrencias
│   ├── metaService.js          # CRUD metas via /api/metas
│   ├── investimentoService.js  # CRUD investimentos via /api/investimentos
│   └── faturaService.js        # Faturas, score, insights, notificacoes
└── utils/
    ├── apiFetch.js             # Wrapper fetch com token JWT + timeout 15s + 2 retries
    ├── formatadores.js         # formatarMoeda (BRL), formatarData (pt-BR)
    └── validadores.js          # validarTransacao() — validacao client-side
```

### Arquitetura de Layout

```
AppLayout
├── Sidebar (fixo 224px)
│   ├── Logo GastoTech (ambar gradient)
│   ├── Navegacao (9 itens com icones, ambar no ativo)
│   └── Botao Sair
└── Main Content
    ├── TopBar (fixo, minimal: Home + Sair)
    └── <Routes /> (conteudo da pagina)
```

### Novas Features — Fase 2

- **HomePage premium** — Grid 65/35, KpiCards com Lucide icons, grafico de area, lista de transacoes com icone por categoria, Score Financeiro, insights inteligentes, metas com barra fina
- **Sidebar fixa** — Substitui o Header horizontal, contem logo + navegacao sempre visivel
- **Conta Principal virtual** — Saldo nao atribuido aparece como "Conta Principal" em todas as telas
- **Ao desativar conta** — Transacoes migram automaticamente para a Conta Principal
- **Score Financeiro** — 0-1000 baseado em poupanca, orcamento, saldo e metas
- **Insights inteligentes** — Alertas de variacao >20% em categorias vs mes anterior
- **Extrato Mensal** — Endpoint `GET /transacoes/extrato?mes=YYYY-MM` com saldo anterior + transacoes + saldo final

### Fluxo de Dados

```
BrowserRouter (react-router-dom v7)
  ↓
App.jsx (auth gate — redireciona /login se sem token)
  ↓
AuthProvider (context — token no localStorage)
  ↓
AppLayout (Sidebar + TopBar)
  ↓
Pagina (Componente UI)
  ↓ chama
Hook (useTransacoes — estado + loading/error + handleUnauthorized)
  ↓ chama
Service (requisicao pura — retorna fetch)
  ↓ chama
apiFetch (wrapper com Authorization: Bearer + timeout + retry)
  ↓
Backend API (HTTP localhost:3000)
```

### Stack Tecnica

| Camada | Tecnologia |
| :--- | :--- |
| Runtime | Node.js >= 22 |
| Framework | React 19 + Vite 6 |
| Estilo | Tailwind CSS 4 (tema claro, ambar premium) |
| Icones | Lucide React (vetorial, 0 emojis) |
| Roteamento | react-router-dom 7 |
| Graficos | Chart.js 4 + react-chartjs-2 |
| PWA | vite-plugin-pwa (Workbox, service worker) |
| Testes | Vitest 4 |
| Lint | ESLint 9 (flat config) |
| Deploy | Docker multi-stage (build Vite → nginx) |
