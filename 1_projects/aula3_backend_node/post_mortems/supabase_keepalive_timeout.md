# Bug: Supabase Connection Timeout (504)

- **Contexto:** `backend/src/config/supabase.js` — inicialização dos clientes Supabase
- **Sintoma:** Requisições falhavam com `Error: Supabase connection timeout (504)` após período de inatividade ou sob carga
- **Causa:** O cliente do Supabase não estava configurado com `keepAlive`, fazendo com que conexões HTTP ociosas fossem descartadas pelo servidor remoto e reutilizadas como se estivessem ativas
- **Solução:**
```js
export const supabase = createClient(supabaseUrl, supabaseAnonKey, {
  auth: { persistSession: false },
  global: { fetch: fetch },
})

export const supabaseAdmin = createClient(supabaseUrl, supabaseServiceKey, {
  auth: { persistSession: false },
  global: { fetch: fetch },
})
```
