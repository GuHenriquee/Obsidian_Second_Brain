# Design System & Jornada UI/UX — GastoTech

> **Atualizacao:** Jul/2026 — Tema claro premium. Paleta ambar como secundaria, Lucide icons, sidebar fixa, layout fintech clean.

---

## 1. Jornada do Usuario

```
[Login] -> [Recuperar Senha] -> [Cadastro]
  |
  v
[Home (Dashboard premium)]
  |-- KPI Cards (Saldo + Entradas + Saidas) com Lucide icons
  |-- Grid 65/35: grafico area + contas | score + metas + orcamentos + insights
  |-- Transacoes Recentes (lista vertical com icone por categoria)
  |-- Acoes rapidas (Nova Entrada / Nova Saida / Transferir)

[Transacoes (/transacoes)] — filtros + busca + tabela completa
[Dashboard (/dashboard)] — graficos Pizza + Barras Chart.js
[Contas (/contas)] — gerenciar contas com cards coloridos
[Orcamentos (/orcamentos)] — limites por categoria com progresso
[Transferencias (/transferencias)] — mover dinheiro entre contas
[Recorrencias (/recorrencias)] — lancamentos recorrentes
[Metas (/metas)] — metas financeiras com progresso e deposito
[Investimentos (/investimentos)] — carteira de ativos + dividendos
```

---

## 2. Especificacao Visual — Tema Claro Premium (Ambar)

### Layout Global

```
┌──────────┬──────────────────────────────────────────────┐
│  Sidebar │  TopBar (Home + Sair)                        │
│  (224px) ├──────────────────────────────────────────────┤
│  Logo    │                                              │
│  🏠 Home │              MAIN CONTENT                    │
│  💳 Trans│                                              │
│  📊 Dash │                                              │
│  🏦 Conta│                                              │
│  📋 Orca │                                              │
│  🔄 Trans│                                              │
│  🔁 Recor│                                              │
│  🎯 Metas│                                              │
│  📈 Inves│                                              │
│          │                                              │
│  🚪 Sair │                                              │
└──────────┴──────────────────────────────────────────────┘
```

### Paleta de Cores (Light Mode)

| Elemento | Classe / Valor | Descricao |
| :--- | :--- | :--- |
| Fundo pagina | `bg-[#fef9f0]` / `bg-slate-50` | Off-white quente |
| Fundo cards | `bg-white` | Branco puro |
| Borda cards | `border border-slate-200` | 1px fina, cinza claro |
| Texto primario | `text-slate-900` (#0F172A) | Quase preto |
| Texto secundario | `text-slate-500` (#64748B) | Cinza medio |
| Texto terciario | `text-slate-400` (#94A3B8) | Cinza claro |

### Cores Semanticas

| Funcao | Classe | HEX |
| :--- | :--- | :--- |
| **Primaria (botao acao)** | `bg-amber-500 hover:bg-amber-600` | #F59E0B |
| **Secundaria (destaques)** | `text-amber-600 / bg-amber-50` | #D97706 |
| **Receitas / entradas** | `text-emerald-600` | #059669 |
| **Despesas / saidas** | `text-rose-600` | #E11D48 |
| **Sidebar ativo** | `bg-amber-100 text-amber-800` | #FEF3C7 / #92400E |
| **Border focus input** | `focus:border-amber-400` | #FBBF24 |

### Componentes

| Componente | Estilo |
| :--- | :--- |
| **Botao primario** | `bg-amber-500 hover:bg-amber-600 text-white rounded-xl shadow-sm` |
| **Botao ghost** | `border border-slate-300 text-slate-600 hover:bg-amber-50 hover:text-amber-700` |
| **Botao perigo** | `bg-red-500 hover:bg-red-600 text-white` |
| **Card** | `bg-white border border-slate-200 rounded-xl` com `border-l-4 border-l-amber-400` |
| **Input** | `bg-white border border-slate-300 rounded-xl focus:border-amber-400` |
| **Modal** | `bg-white border border-slate-200 border-t-4 border-t-amber-400 rounded-2xl` |
| **Sidebar item ativo** | `bg-amber-100 text-amber-800 shadow-sm` |
| **Sidebar item hover** | `hover:bg-amber-50 hover:text-amber-700` |
| **Tabela header** | `bg-amber-50/60 text-slate-500` |
| **Tabela row hover** | `hover:bg-amber-50/60` |
| **Skeleton** | `bg-slate-200/70 animate-pulse rounded-xl` |

### Icones

- **Biblioteca:** `lucide-react` (vetorial, stroke-width 2)
- **Proibido:** uso de emojis como icones estruturais
- **Tamanhos:** `size={16}` (inline), `size={18}` (secao), `size={24}` (cards)
- **Cores:** seguem a cor semantica do contexto (emerald para receita, rose para despesa, amber para acoes)

| Categoria | Icone Lucide |
|-----------|-------------|
| Alimentacao | `UtensilsCrossed` |
| Transporte | `Car` |
| Moradia | `Home` |
| Lazer | `Gamepad2` |
| Saude | `HeartPulse` |
| Educacao | `GraduationCap` |
| Saldo | `Wallet` |
| Entrada | `ArrowDownLeft` |
| Saida | `ArrowUpRight` |
| Adicionar | `Plus` |
| Meta | `Target` |
| Calendario | `Calendar` |

### Tipografia

- Fonte: Montserrat (via Google Fonts)
- Tabela de escala:

| Uso | Classe |
| :--- | :--- |
| Titulo pagina | `text-xl font-bold text-slate-900` |
| Secao | `text-sm font-semibold text-slate-900` |
| Corpo | `text-sm text-slate-700` |
| Valores KPI | `text-2xl font-bold tabular-nums` |
| Pequeno | `text-xs text-slate-400` |
| Label | `text-xs text-slate-500 font-medium` |

---

## 3. Efeitos de Fundo

```css
background:
  radial-gradient(circle at 50% 0%, rgba(245, 158, 11, 0.04) 0%, transparent 50%),
  radial-gradient(circle at 85% 20%, rgba(245, 158, 11, 0.03) 0%, transparent 40%),
  radial-gradient(circle at 15% 80%, rgba(245, 158, 11, 0.03) 0%, transparent 50%);
```

---

## 4. Estados Obrigatorios

| Estado | Implementacao |
| :--- | :--- |
| **Loading** | Skeleton `bg-slate-200/70 animate-pulse rounded-xl` |
| **Ideal** | Dados renderizados normalmente |
| **Erro** | Card `bg-rose-50 border border-rose-200 text-rose-600` + botao "Tentar novamente" |
| **Vazio** | Card centralizado com texto "Nenhum(a) [recurso] encontrado(a)" |

---

## 5. Graficos (Chart.js)

### Area — Evolucao Mensal (HomePage)
- Entradas: `borderColor: #059669`, `backgroundColor: rgba(5,150,105,0.08)`
- Saidas: `borderColor: #e11d48`, `backgroundColor: rgba(225,29,72,0.08)`
- `tension: 0.4`, `fill: true`, `pointRadius: 0`
- Tooltip: fundo `#0f172a`, cornerRadius 8px

### Pizza — Gastos por Categoria (DashboardPage)
- Cores: `["#fbbf24", "#10b981", "#3b82f6", "#f97316", "#ef4444", "#a855f7", "#ec4899", "#06b6d4"]`

### Barras — Entradas vs Saidas (DashboardPage)
- Entradas: `#10b981`
- Saidas: `#fbbf24`

---

## 6. Microinteracoes

- Transicoes: `transition-all duration-200` (hover, focus, active)
- Hover cards: `hover:border-slate-300 hover:shadow-sm`
- Hover botoes: 150-300ms com ease-out
- Skeleton: `animate-pulse` (1.5s cycle)
- Progress bars: `transition-all duration-500` para animacao suave

---

## 7. Componentes Compartilhados

| Componente | Caminho | Descricao |
| :--- | :--- | :--- |
| `AppLayout` | `src/components/` | Wrapper global: Sidebar + TopBar + conteudo |
| `Sidebar` | `src/components/` | Menu fixo a esquerda com logo + navegacao |
| `Button` | `src/components/` | Botao com variants primary/danger/ghost |
| `Card` | `src/components/` | Card com acento de cor na borda esquerda |
| `Input` | `src/components/` | Input estilizado com estado de erro |
| `Modal` | `src/components/` | Modal com backdrop blur + Escape |
| `Skeleton` | `src/components/` | Placeholder pulsante |
| `TransactionTable` | `src/components/` | Tabela com coluna Conta, busca, 4 estados |
| `KpiCard` | `src/features/transacoes/components/` | Card KPI com Lucide icon + variacao |
| `RecentTransactions` | `src/features/transacoes/components/` | Lista vertical com icone por categoria |
| `ExpenseChart` | `src/features/transacoes/components/` | Grafico area Chart.js |
| `BudgetGoals` | `src/features/transacoes/components/` | Painel de metas com barras finas |
| `ContaCard` | `src/features/contas/components/` | Card colorido de conta com botoes visiveis |
| `OrcamentoProgressBar` | `src/features/orcamentos/components/` | Barra de progresso com cor condicional |

---

## 8. Anti-patterns (nao fazer)

- Usar emojis como icones estruturais (🚫 → usar Lucide)
- Fundo branco puro `#FFFFFF` sem contraste com cards (usar `#fef9f0` ou `slate-50`)
- Botoes sem hover state (sempre `hover:` com transicao)
- Cores saturadas (preferir emerald-600, rose-600, amber-500)
- Cards sem borda definida (sempre `border border-slate-200` + accent color)
