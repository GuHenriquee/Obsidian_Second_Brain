# 🚀 Onboarding e Infraestrutura Local

### 📝 Apresentação do Arquivo
*Centraliza o passo a passo para configurar o ambiente de desenvolvimento do zero. Reduz o tempo de onboarding de novos devs e guia a IA no diagnóstico de problemas de dependências ou ambiente via terminal.*

## Pré-requisitos

- Node.js >= 22.0.0
- npm >= 10
- Git
- PowerShell 5.1+ (Windows)

## Setup Inicial

O projeto é composto por **2 repositórios independentes**: `checklist-backend` (API Express) e `checklist-frontend` (SPA React).

```powershell
# Backend (API Express)
git clone <repo-backend-url> backend
cd backend
npm install
# Copiar .env.example -> .env e preencher credenciais do Supabase
npm run dev

# Frontend (SPA React) — em outro terminal ou após o backend
git clone <repo-frontend-url> frontend
cd frontend
npm install
npm run dev
```

## Serviços Externos

| Serviço | Propósito | Onde obter credenciais |
| :--- | :--- | :--- |
| Supabase | Auth (JWT) + banco PostgreSQL | Console do projeto Supabase |
| Vite | Dev server + bundler do frontend | Já incluso no `package.json` |
| Express | API REST do backend | Já incluso no `package.json` |

## Portas

| Porta | Serviço |
| :--- | :--- |
| `3000` | Backend API (Express) |
| `5173` | Frontend Dev Server (Vite) |
| `54321` | Supabase local (se usando CLI) |

## Troubleshooting Comum

- `EADDRINUSE :::3000` → matar processo na porta 3000: `npx kill-port 3000`
- `npm install` falha → verificar Node >= 22: `node --version`
- Token expirado no frontend → limpar `localStorage` e fazer login novamente
