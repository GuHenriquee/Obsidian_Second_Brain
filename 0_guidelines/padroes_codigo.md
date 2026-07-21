opencode "@escrivao preencha o arquivo 'segundo_cerebro/0_guidelines/padroes_codigo.md' estruturando os padrões de código oficiais da empresa para tecnologias Frontend e Backend conforme o modelo abaixo:"

# 📐 Diretrizes de Arquitetura e Padrões de Código

## 💻 1. Padrão Frontend (React 19 + Tailwind)
Todo projeto frontend deve seguir a arquitetura **Feature-Driven/Modular**. A estrutura de pastas dentro do diretório de código real deve ser:
- `src/components/`: Componentes globais e reutilizáveis (botões, inputs).
- `src/features/[nome_da_feature]/`: Módulos isolados por domínio (ex: `dashboard`, `transacoes`). Cada feature deve conter:
  - `components/`: Componentes exclusivos daquela tela.
  - `hooks/`: Custom hooks para isolar a lógica de estado/negócio.
  - `services/`: Chamadas diretas de API/Supabase.

## 🟢 2. Padrão Backend (Node.js + Express)
Todo projeto backend deve seguir a arquitetura **Multicamadas (Layered)**, garantindo o isolamento de responsabilidades:
- `src/routes/`: Definição puramente dos endpoints HTTP e mapeamento de verbos (GET, POST).
- `src/middlewares/`: Validações de segurança, tratamento de CORS e checagem de tokens.
- `src/controllers/`: Captura das requisições, extração de parâmetros (req.body, req.params) e envio da resposta HTTP.
- `src/services/`: Onde mora a **Regra de Negócio Real**. Cálculos, validações de saldo e comunicação com o banco de dados.
- `src/config/`: Conexões externas e inicialização do Supabase/Banco de Dados.

## 🚨 3. Regras Globais de Resiliência
- **Tratamento de Erros:** Obrigatório o uso de blocos `try/catch` em todos os controllers e services no backend.
- **Segurança:** Nenhuma chave de API ou credencial pode estar hardcoded no código; uso obrigatório de `dotenv` (.env).

---

## 🗄️ 3. Padrão de Integração com Banco (Supabase)

### Inicialização do Cliente (Singleton)
Toda conexão com o Supabase no backend deve morar obrigatoriamente em `src/config/supabase.js`. O cliente deve ser exportado como uma instância única (Singleton) seguindo este modelo:

```javascript
import { createClient } from '@supabase/supabase-js';
import dotenv from 'dotenv';

dotenv.config();

const supabaseUrl = process.env.SUPABASE_URL;
const supabaseKey = process.env.SUPABASE_ANON_KEY;

if (!supabaseUrl || !supabaseKey) {
  throw new Error('🚨 Erro Crítico: Variáveis de ambiente do Supabase não configuradas!');
}

export const supabase = createClient(supabaseUrl, supabaseKey);
```

### 💾 3.1 Definição de Tabelas (Banco de Dados)
- **Localização:** Todo projeto que utilize banco de dados deve ter um arquivo chamado `schema.sql` na raiz da sua documentação no Obsidian (ex: `segundo_cerebro/1_projects/sys_controle_gastos_backend_node/schema.sql`).
- **Formato:** O arquivo deve conter os comandos puramente em SQL Nativo (`CREATE TABLE`) incluindo chaves primárias, estrangeiras e constraints (regras do banco).
- **Sincronização:** O agente @infra deve ler esse arquivo SQL e utilizá-lo como a "verdade absoluta" para entender quais tabelas existem e qual é o formato dos objetos (colunas, tipos de dados) que o backend irá manipular.

---

## 🔗 4. Fluxo de Integração Ponta a Ponta (Fullstack)

Sempre que uma nova funcionalidade envolver Banco, Back e Front, os agentes devem seguir rigorosamente este fluxo de integração de dados:

### 1. Camada de Dados (Supabase) -> API Backend (Node)
- **Tipagem e Tabelas:** O backend deve espelhar exatamente os campos das tabelas do Supabase (ex: se a tabela usa `snake_case`, o Service do Node recebe em `snake_case` e pode tratar para `camelCase` se necessário).
- **Variáveis de Ambiente Mútuas:** O arquivo `.env` do backend deve conter `SUPABASE_URL` e `SUPABASE_ANON_KEY` para autenticação na API do banco.

### 2. API Backend (Node) -> Frontend (React)
- **Contrato de Resposta (JSON):** Toda resposta da API Node para o Frontend deve seguir o padrão de envelopamento:
  - **Sucesso (HTTP 200/201):** `{ "success": true, "data": [...] }`
  - **Erro (HTTP 400/500):** `{ "success": false, "error": "Mensagem clara do erro" }`
- **CORS e Portas:** O backend deve expor explicitamente a porta padrão (ex: `PORT=3000`) e o middleware de CORS deve liberar a URL exata do ambiente de desenvolvimento do Frontend (ex: `http://localhost:5173`).

### 3. Frontend (React) -> Usuário
- **Isolamento de URL:** O arquivo `.env` do frontend deve conter `VITE_API_URL=http://localhost:3000`, apontando para a API do Node, e **NUNCA** chamar o Supabase diretamente se a arquitetura do projeto exigir intermediação do Backend.
- **Tratamento de Erros no Front:** O `service` do React deve capturar o JSON de erro do Node (`error.response.data.error`) e repassar para o Hook para que a tela exiba um alerta amigável ao usuário.

opencode "@escrivao adicione a seção '🎨 5. Diretrizes de UI/UX e Design System' no final do arquivo 'segundo_cerebro/0_guidelines/padroes_codigo.md' com as seguintes regras:"

---
## 🎨 5. Diretrizes de UI/UX e Design System

### 🎨 5.1 Design System: GastoTech Cyber-Minimalista (High Contrast)

#### 🌓 Cores de Superfície e Fundo (Base)
- **Fundo Principal (Background):** `zinc-950` (`#09090b`) — Preto puro para contraste absoluto.
- **Superfície de Cards/Módulos (Surface):** `white` (`#ffffff`) — Cards brancos e limpos flutuando sobre o fundo preto, ou o inverso para Modo Claro.
- **Bordas e Divisores:** `zinc-800` (`#27272a`) — Linhas finas pretas/escuras para demarcação cirúrgica.

#### 🟡 Cores de Destaque e Interação (Marca)
- **Acentuação / Botões Principais / Destaques:** `amber-400` (`#fbbf24`) — Amarelo vibrante com textos em preto (`text-zinc-950`). Passa a ideia de atenção, ouro e riqueza.
- **Textos de Título:** `zinc-50` ou `zinc-950` — Dependendo do fundo do card, preto no branco ou branco no preto.

#### 📈 Cores de Fluxo de Caixa (Feedback)
- **Entradas / Receitas / Saldos Positivos:** `emerald-500` (`#10b981`) — Verde vivo sobre fundos escuros ou claros.
- **Saídas / Despesas / Alertas:** `zinc-950` ou `amber-500` para manter a sobriedade, com alertas críticos em vermelho somente quando necessário.

#### 🧱 Componentes Padrão (Tailwind Classes)
| Elemento | Classes |
| :--- | :--- |
| Fundo da página | `bg-zinc-950` |
| Cards | `bg-white text-zinc-950 border border-zinc-800 rounded-2xl` |
| Botão primário | `bg-amber-400 text-zinc-950 hover:bg-amber-300 font-semibold rounded-xl shadow-lg shadow-amber-400/20` |
| Botão ghost | `border border-zinc-800 text-zinc-400 hover:bg-zinc-900 hover:text-white` |
| Input padrão | `bg-zinc-950 border border-zinc-800 text-white rounded-xl px-4 py-3 placeholder-zinc-600 focus:border-amber-400` |
| Input erro | `border-red-500 focus:border-red-400 bg-zinc-950` |
| Texto principal | `text-white` (sobre escuro) ou `text-zinc-950` (sobre claro) |
| Texto secundário | `text-zinc-400` |
| Skeleton | `bg-zinc-800 animate-pulse rounded-xl` |

### Estados Obrigatórios de Componentes (mantido)
Qualquer tela ou fluxo gerado para o frontend deve detalhar:
1. **Loading State:** Como a tela se comporta enquanto os dados estão sendo buscados (Skeletons piscando com `bg-zinc-800 animate-pulse`).
2. **Error State:** Alertas visuais claros, legíveis e com mensagens amigáveis (input com borda `border-red-500` e texto descritivo abaixo).
3. **Empty State:** Ilustração textual ou mensagem limpa quando o usuário não tiver dados (ex: "Nenhuma transação encontrada. Clique abaixo para adicionar!").