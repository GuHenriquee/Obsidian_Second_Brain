# 🔗 Dependências Externas — Backend Aula3

### 📝 Apresentação do Arquivo
*Mapeia todos os serviços e dependências dos quais o backend depende.*

| Projeto / Serviço | Tipo | URL / Local | Impacto se indisponível |
| :--- | :--- | :--- | :--- |
| Supabase | BaaS externo (Auth + DB) | Console Supabase | Autenticação quebra, banco inacessível |
| Node.js | Runtime | `>= 22` | Servidor não sobe |
| Express 5 | Framework HTTP | npm | Nenhuma rota funciona |
| @supabase/supabase-js | Client SDK | npm | Conexão com Supabase quebra |
| cors | Middleware | npm | Requisições cross-origin bloqueadas |

## Portas

| Porta | Serviço |
| :--- | :--- |
| `3000` | API Express |
