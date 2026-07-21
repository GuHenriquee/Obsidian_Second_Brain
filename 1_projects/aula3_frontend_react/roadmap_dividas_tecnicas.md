# 📌 Roadmap e Dívidas Técnicas — Projeto React Aula3

### 📝 Apresentação do Arquivo
*Lista melhorias pendentes e "gambiarras conscientes" deixadas por prazos. Serve como repositório de tarefas prontas para o OpenCode: leia este arquivo, escolha uma dívida e resolva no código.*

## Dívidas Técnicas

- [x] Substituir URL hardcoded `localhost:3000` por variável de ambiente (`VITE_API_URL`) no `services/api.js` — *Resolvido em 08/07/2026*
- [ ] Migrar `token` de prop drilling para React Context — `token` e `onLogout` são passados por 3 níveis (App → Page → Hook)
- [ ] Adicionar testes unitários nos hooks com Vitest + React Testing Library
- [ ] Unificar estratégia de estilo — há CSS Modules + Tailwind misturados no mesmo componente
- [ ] Adicionar timeout/retry no `apiFetch` para conexões lentas

## Roadmap

- [ ] Tela de "Esqueci minha senha" com fluxo de recuperação via Supabase
- [ ] Paginação nas tarefas (atualmente carrega todas de uma vez)
- [ ] Drag and drop para reordenar tarefas
- [ ] Filtro por data/prazo no checklist
