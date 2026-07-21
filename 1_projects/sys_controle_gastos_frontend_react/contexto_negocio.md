# Contexto de Negocio — GastoTech (Frontend)

### Apresentacao do Arquivo
*Explica o que o sistema faz, qual problema resolve e quem e o usuario final.*

> **Status:** Atualizado em Jul/2026.

## O que e o sistema?

O **GastoTech** e um sistema web PWA de controle de gastos pessoais. O usuario cadastra transacoes financeiras (entradas e saidas), organiza por categoria, visualiza o fluxo de caixa em um dashboard com graficos e gerencia multiplas carteiras com orcamentos.

## Publico-alvo

Pessoas fisicas que desejam organizar financas pessoais com interface moderna e feedback visual imediato.

## Funcionalidades principais (atual)

- **Cadastro, login e recuperacao de senha** com email/senha via Supabase Auth (JWT)
- **CRUD de transacoes** com descricao, valor, categoria e data
- **Categorias pre-definidas** (Alimentacao, Transporte, Moradia, Lazer, Saude, Educacao, Outros)
- **Dashboard com graficos** — pizza (gastos por categoria) + barras (entradas vs saidas)
- **Paginacao e filtros** — filtrar transacoes por tipo, categoria e periodo
- **Persistencia de sessao** via token JWT no localStorage
- **PWA** — service worker para cache offline e instalacao como app nativo

## Funcionalidades a implementar (V2)

- **Contas / Carteiras** — gerenciar multiplas contas (corrente, poupanca, dinheiro, investimento)
- **Orcamentos mensais** — definir limites por categoria com barra de progresso
- **Transferencias** — movimentar dinheiro entre contas
- **Relatorios PDF** — download do relatorio mensal gerado pelo backend

## Fluxo principal do usuario

1. Usuario se cadastra com email e senha → redirecionado ao login
2. Faz login e recebe token JWT (salvo em localStorage)
3. Visualiza **Home** com saldo atual, cards de entradas/saidas e extrato
4. Adiciona transacao via formulario inline (descricao, valor, categoria, tipo)
5. Edita ou cancela transacoes existentes (modal)
6. Navega para **Dashboard** para ver graficos de analise
7. Navega para **Transacoes** para lista completa com filtros e paginacao
8. Faz logout → token removido, redirecionado ao login

## Rotas da aplicacao

| Rota | Pagina | Auth |
| :--- | :--- | :--- |
| /login | LoginPage | Nao |
| /cadastro | CadastroPage | Nao |
| /recuperar-senha | RecuperarSenhaPage | Nao |
| / | HomePage (dashboard unificado) | Sim |
| /transacoes | TransacoesPage (lista completa) | Sim |
| /dashboard | DashboardPage (graficos) | Sim |

## Dependencias de negocio

- Conexao com internet obrigatoria (Supabase cloud)
- Backend Express rodando em `VITE_API_URL` (default localhost:3000)
