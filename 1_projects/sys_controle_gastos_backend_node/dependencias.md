# Dependencias Externas — GastoTech (Backend)

## Servicos Externos

| Projeto / Servico | Tipo | URL / Local | Impacto se indisponivel |
| :--- | :--- | :--- | :--- |
| Supabase | BaaS externo (Auth + DB) | Console Supabase | Autenticacao quebra, banco inacessivel |
| Node.js | Runtime | >= 22 | Servidor nao sobe |

## Pacotes npm (dependencies)

| Pacote | Versao | Proposito |
| :--- | :--- | :--- |
| express | ^5.x | Framework HTTP |
| @supabase/supabase-js | ^2.x | Client SDK para Supabase (Auth + DB) |
| cors | ^2.x | Middleware CORS cross-origin |
| helmet | ^8.x | Headers de seguranca HTTP |
| dotenv | ^16.x | Carregar variaveis de ambiente |
| express-rate-limit | ^7.x | Rate limiting em rotas publicas |
| pdfkit | ^0.15.x | Geracao de relatorios PDF |
| zod | ^3.x | Validacao de schemas |

## Pacotes npm (devDependencies)

| Pacote | Versao | Proposito |
| :--- | :--- | :--- |
| vitest | ^4.x | Test runner |
| supertest | ^7.x | Testes HTTP de integracao |
| jsdom | ^26.x | DOM simulation para testes |
| @testing-library/jest-dom | ^6.x | Matchers adicionais para testes |

## Portas

| Porta | Servico |
| :--- | :--- |
| 3000 | API Express |
