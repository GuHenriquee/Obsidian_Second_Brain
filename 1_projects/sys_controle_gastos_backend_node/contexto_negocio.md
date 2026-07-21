# Contexto de Negocio — GastoTech (Backend)

### Apresentacao do Arquivo
*Explica o dominio, regras de negocio e fluxos que o backend do GastoTech deve implementar.*

> **Status:** Atualizado em Jul/2026 — inclui V2 (contas, orcamentos, transferencias, relatorios).

## O que e o sistema?

API REST do GastoTech — sistema de controle de gastos pessoais. Gerencia autenticacao, CRUD de transacoes, multiplas carteiras (contas), orcamentos mensais e transferencias entre contas.

## Funcionalidades da API

- **Autenticacao** — cadastro, login e recuperacao de senha via Supabase Auth
- **CRUD de transacoes** — criar, listar (com paginacao e filtros), editar e cancelar transacoes
- **Contas / Carteiras (V2)** — gerenciar multiplas contas (corrente, poupanca, dinheiro, investimento)
- **Orcamentos mensais (V2)** — definir limites por categoria/mes com acompanhamento de gasto
- **Transferencias (V2)** — movimentar dinheiro entre contas do mesmo usuario
- **Controle de saldo** — valida se saida nao excede saldo disponivel (por conta quando V2)
- **Categorizacao** — categorias pre-definidas: Alimentacao, Transporte, Moradia, Lazer, Saude, Educacao, Outros
- **Relatorios** — geracao de PDF mensal com resumo financeiro

## Regras de Negocio

- **Saldo negativo:** bloquear transacao de saida se valor exceder saldo disponivel → retornar 422
- **Saldo por conta (V2):** `calcular_saldo_por_conta()` considera saldo_inicial + transacoes + transferencias
- **Categoria obrigatoria:** rejeitar transacao sem categoria valida
- **Imutabilidade:** transacoes nao sao excluidas fisicamente — apenas `status = cancelada`
- **Contas diferentes:** transferencias exigem `conta_origem_id <> conta_destino_id` (CHECK constraint)
- **Orcamento unico:** um orcamento por categoria por mes (UNIQUE constraint `user_id, categoria, mes`)
- **Auditoria:** `created_at` e `updated_at` em todas as tabelas

## Endpoints

### Auth (publicas, rate-limited 10req/15min)
| Metodo | Rota | Descricao |
| :--- | :--- | :--- |
| POST | /api/auth/cadastro | Cadastro de usuario |
| POST | /api/auth/login | Login de usuario |
| POST | /api/auth/recuperar-senha | Envia email de recuperacao |

### Transacoes (protegidas)
| Metodo | Rota | Descricao |
| :--- | :--- | :--- |
| GET | /api/transacoes | Listar com paginacao e filtros (tipo, categoria, dataInicio, dataFim) |
| GET | /api/transacoes/resumo | Resumo mensal (entradas, saidas, porCategoria) |
| GET | /api/transacoes/:id | Buscar transacao por ID |
| POST | /api/transacoes | Criar transacao (valida saldo para saidas) |
| PUT | /api/transacoes/:id | Editar transacao |
| DELETE | /api/transacoes/:id | Cancelar transacao (soft delete) |

### Contas / Carteiras — V2 (protegidas)
| Metodo | Rota | Descricao |
| :--- | :--- | :--- |
| GET | /api/contas | Listar contas ativas do usuario |
| POST | /api/contas | Criar conta (nome, tipo, saldo_inicial, cor, icone) |
| PUT | /api/contas/:id | Editar conta |

### Orcamentos — V2 (protegidas)
| Metodo | Rota | Descricao |
| :--- | :--- | :--- |
| GET | /api/orcamentos | Listar orcamentos (filtro opcional: mes). Retorna gasto e percentual. |
| POST | /api/orcamentos | Criar orcamento (categoria, mes, limite) |
| PUT | /api/orcamentos/:id | Editar limite do orcamento |
| DELETE | /api/orcamentos/:id | Remover orcamento |

### Relatorios (protegidas)
| Metodo | Rota | Descricao |
| :--- | :--- | :--- |
| GET | /api/relatorios/mensal?mes=YYYY-MM | Gerar PDF do relatorio mensal |

### Transferencias — V2 (protegidas)
| Metodo | Rota | Descricao |
| :--- | :--- | :--- |
| GET | /api/transferencias | Listar transferencias |
| POST | /api/transferencias | Criar transferencia (valida saldo da origem) |
