# 🔗 Dependências Externas — Projeto React Aula3

### 📝 Apresentação do Arquivo
*Mapeia todos os serviços e projetos externos dos quais este sistema depende. Permite que a IA entenda o ecossistema sem inspecionar código e diagnostique falhas cross-project com precisão.*

| Projeto / Serviço | Tipo | URL / Local | Impacto se indisponível |
| :--- | :--- | :--- | :--- |
| `backend/` (API Express) | API REST interna | `localhost:3000` | Frontend inteiro quebra — login, tarefas, perfil |
| Supabase | BaaS externo (Auth + DB) | Console Supabase | Autenticação offline, banco inacessível |
| Vite | Dev server / bundler | `localhost:5173` | Dev local não sobe |
| React Router DOM v7 | Lib de roteamento | npm | Navegação entre páginas quebra |
| Tailwind CSS v4 | Framework de estilo | npm + Vite plugin | Estilização global falha |

## Portas

| Porta | Serviço |
| :--- | :--- |
| `3000` | Backend API (Express) |
| `5173` | Frontend Dev Server (Vite) |
