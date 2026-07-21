# 🔑 Variáveis de Ambiente (.env) — Projeto React Aula3

### 📝 Apresentação do Arquivo
*Mapeia todas as variáveis de ambiente necessárias para rodar o projeto em desenvolvimento.*

## Frontend (`frontend/.env`)

| Variável | Descrição | Obrigatório | Padrão |
| :--- | :--- | :--- | :--- |
| `VITE_API_URL` | URL base da API backend | Não | `http://localhost:3000` |

## Backend (`backend/.env`)

| Variável | Descrição | Obrigatório |
| :--- | :--- | :--- |
| `SUPABASE_URL` | URL do projeto Supabase | Sim |
| `SUPABASE_ANON_KEY` | Chave pública anônima (auth) | Sim |
| `SUPABASE_SERVICE_ROLE_KEY` | Chave de serviço (banco) | Sim |

**⚠️ Atenção:** Nunca versionar o `.env`. Usar `.env.example` como referência.
