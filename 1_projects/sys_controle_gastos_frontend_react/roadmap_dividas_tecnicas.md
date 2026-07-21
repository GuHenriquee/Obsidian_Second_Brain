# Roadmap e Dividas Tecnicas — GastoTech (Frontend)

> **Status:** Atualizado em Jul/2026 — Fase 2 concluida. Sidebar, tema claro ambar, Lucide icons, premium dashboard, metas, investimentos, score, insights.

## Roadmap — Fase 1 (Concluido)

- [x] Coluna Conta na TransactionTable
- [x] Conta Principal automatica + virtual
- [x] Busca por descricao (query param `q`)
- [x] Comparativo mensal (vs mes passado)
- [x] Lancamentos recorrentes (/recorrencias)
- [x] Cartao de credito (tipo 'credito' nas contas)

## Roadmap — Fase 2 (Concluido em Jul/2026)

### Layout & Navegacao
- [x] Sidebar fixa substitui Header horizontal — AppLayout + Sidebar.jsx
- [x] TopBar minimalista (apenas Home + Sair)
- [x] 9 itens de navegacao com icones

### Design System
- [x] Tema claro com fundo `#fef9f0` (off-white quente)
- [x] Paleta ambar como secundaria (botao primario, sidebar ativo, acentos)
- [x] Substituicao de roxo/violeta por ambar em todo o projeto
- [x] Substituicao de emojis por Lucide React icons
- [x] Cards com borda fina 1px `slate-200` + acento de cor na esquerda
- [x] Microinteracoes 200ms em todos os elementos interativos

### HomePage Premium
- [x] KPI Cards (Saldo/Entradas/Saidas) com Lucide icons + variacao %
- [x] Grid 65/35 com grafico de area + contas | score + metas + orcamentos + insights
- [x] RecentTransactions — lista vertical com icone por categoria
- [x] Contas compactas com barra de %
- [x] Score Financeiro (0-1000) com classificacao
- [x] Insights inteligentes (alertas de variacao >20%)
- [x] Metas com barras finas de progresso

### Novas Features
- [x] Metas Financeiras (/metas) — CRUD com progresso e deposito
- [x] Investimentos (/investimentos) — Carteira com rentabilidade e dividendos
- [x] Score Financeiro — Calculo no backend, exibicao na Home
- [x] Insights inteligentes — Baseados em variacao vs mes anterior
- [x] Extrato Mensal — `GET /transacoes/extrato?mes=YYYY-MM`

### Melhorias Visuais
- [x] ContaCard — Botoes Editar/Desativar sempre visiveis (nao so no hover)
- [x] ContaCard — Borda lateral colorida, saldo em `text-3xl`, layout horizontal
- [x] OrcamentosPage — Cards com borda colorida, botoes Editar/Remover sempre visiveis
- [x] KpiCard — Icone de fundo ambar no saldo, verde em entradas, rose em despesas

## Dividas Tecnicas Pendentes

- [ ] Categorias customizaveis pelo usuario
- [ ] Testes de integracao nos componentes (RTL + userEvent)
- [ ] Code-splitting para reduzir chunk size (>500kB)

## Roadmap Futuro

- [ ] Split de despesa em multiplas categorias
- [ ] Notificacoes de orcamento estourado (push/local)
- [ ] Exportacao CSV/Excel
- [ ] Cartao de Credito completo (fatura mensal, parcelamento)
- [ ] Importacao OFX/CSV
- [ ] Modo escuro (dark mode toggle)
- [ ] Metas com deposito automatico por categoria
