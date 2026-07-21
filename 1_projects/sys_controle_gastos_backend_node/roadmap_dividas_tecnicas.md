# Roadmap e Dividas Tecnicas — GastoTech (Backend)

> **Status:** Atualizado em Jul/2026 — Fase 2 concluida. Metas, Investimentos, Score, Insights, Extrato, Faturas.

## Fase 1 (Concluido)

- [x] Conta Principal automatica no cadastro (com rollback)
- [x] JOIN transacoes + contas (conta_nome, conta_cor)
- [x] Comparativo mensal GET /transacoes/comparativo
- [x] Busca por descricao (query param q, ilike)
- [x] CRUD Recorrencias (tabela + controller + routes)
- [x] Cartao de credito (tipo 'credito' em contas)
- [x] migration_v4.sql

## Fase 2 — Concluido em Jul/2026

### Metas Financeiras
- [x] Tabela `metas` — id, user_id, nome, valor_alvo, valor_atual, data_limite, cor, icone, concluida
- [x] CRUD completo: GET/POST /api/metas, PUT/DELETE /api/metas/:id
- [x] Depositar em meta: POST /api/metas/:id/depositar

### Investimentos
- [x] Tabela `investimentos` — id, user_id, nome, tipo (acao/fii/cdb/tesouro/crypto), quantidade, preco_medio, preco_atual, data_compra, corretora
- [x] CRUD completo: GET/POST /api/investimentos, PUT/DELETE /api/investimentos/:id
- [x] Dividendos: GET/POST /api/investimentos/dividendos (tabela `dividendos`)
- [x] Rentabilidade calculada automaticamente

### Faturas de Cartao
- [x] Tabela `faturas` — id, user_id, conta_id, mes_referencia, data_fechamento, data_vencimento, valor_total, status
- [x] CRUD: GET/POST /api/faturas, PUT /api/faturas/:id
- [x] Transacao parcelada: POST /api/faturas/transacao-parcelada (gera N transacoes com parcela_atual/parcela_total)
- [x] Colunas `parcela_atual`, `parcela_total`, `fatura_id` em transacoes

### Score Financeiro
- [x] GET /api/score — Calcula score 0-1000 baseado em:
  - Poupanca (300pts): taxa de economia do mes
  - Orcamento (250pts): aderencia aos limites
  - Saldo (250pts): proporcao saldo / entradas
  - Metas (200pts): % de metas concluidas
- [x] Classificacao: Critico/Atencao/Regular/Bom/Excelente

### Insights Inteligentes
- [x] GET /api/insights — Compara o mes atual vs anterior por categoria
- [x] Alertas quando variacao > 20% ("Voce gastou 30% mais em alimentacao")
- [x] Alertas positivos quando economia > 30% da renda

### Notificacoes
- [x] Tabela `notificacoes` — tipo (orcamento_50/80/100, fatura_vencendo, meta_concluida), lida, titulo, mensagem
- [x] GET /api/notificacoes (com contagem de pendentes)
- [x] PUT /api/notificacoes/:id/lida

### Extrato Mensal
- [x] GET /transacoes/extrato?mes=YYYY-MM — Retorna saldo anterior, transacoes do mes, entradas, saidas, saldo final

### Migracao ao Desativar Conta
- [x] Ao desativar conta, transacoes e transferencias migram para Conta Principal
- [x] Orcamentos da conta sao removidos

### Outras Melhorias
- [x] Tabela `rateios` para split de despesa (modelo pronto)
- [x] migration_v5.sql — 6 novas tabelas
- [x] 10 rotas registradas no app.js

## Dividas Tecnicas Pendentes

- [ ] Testes de integracao com Supertest nas rotas protegidas
- [ ] Testes unitarios para novos controllers (metas, investimentos, score)
- [ ] Rate limiting em todas as rotas (nao apenas auth)

## Roadmap Pendente

- [ ] Importacao de extrato bancario (OFX/CSV)
- [ ] Webhooks para sync bancaria automatica
- [ ] Notificacoes push (integração com service worker)
- [ ] Automacao de recorrencias (job scheduler para criar transacoes automaticamente)
