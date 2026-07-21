# Dependencias Externas — GastoTech (Frontend)

## Servicos Externos

| Projeto / Servico | Tipo | URL / Local | Impacto se indisponivel |
| :--- | :--- | :--- | :--- |
| gastotech_backend | API REST | `VITE_API_URL` (default localhost:3000) | Frontend inteiro quebra — auth, transacoes, saldo |
| Supabase | BaaS externo (Auth + DB) | Console Supabase | Autenticacao offline, banco inacessivel |

## Pacotes npm (dependencies)

| Pacote | Versao | Proposito |
| :--- | :--- | :--- |
| react | ^19.x | Framework UI |
| react-dom | ^19.x | Renderizacao DOM |
| react-router-dom | ^7.x | Roteamento SPA |
| chart.js | ^4.x | Biblioteca de graficos |
| react-chartjs-2 | ^5.x | Wrapper React para Chart.js |

## Pacotes npm (devDependencies)

| Pacote | Versao | Proposito |
| :--- | :--- | :--- |
| vite | ^6.x | Bundler e dev server |
| @vitejs/plugin-react | ^4.x | Suporte React no Vite |
| @tailwindcss/vite | ^4.x | Plugin Tailwind CSS v4 para Vite |
| tailwindcss | ^4.x | Framework CSS utilitario |
| vite-plugin-pwa | ^0.21.x | PWA (service worker + manifest) |
| eslint | ^9.x | Linter (flat config) |
| eslint-plugin-react-hooks | ^5.x | Regras de hooks React |
| eslint-plugin-react-refresh | ^0.4.x | Hot refresh no lint |
| vitest | ^4.x | Test runner |
| @testing-library/jest-dom | ^6.x | Matchers para DOM nos testes |

## Portas

| Porta | Servico |
| :--- | :--- |
| 3000 | Backend API (Express) |
| 5173 | Frontend Dev Server (Vite) |
| 5173 | Frontend Producao (nginx via Docker) |
