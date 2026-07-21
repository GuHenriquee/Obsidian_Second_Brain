# Bug: CRUD do useTodos sem tratamento de erro

- **Contexto:** `src/hooks/useTodos.js` — refatoração de `ChecklistPage.jsx` ([[arquitetura]])
- **Sintoma:** Modal de criação/edição não fechava após erro na API; exceção propagava para o componente e impedia `closeDialog()`
- **Causa:** `authFetch` original tratava erros retornando `null`, mas `useTodos` removeu o try/catch nos métodos CRUD
- **Solução:**
```js
const createTodo = useCallback(async (data) => {
  try {
    const nova = await todoService.createTodo(token, data)
    setTodos(prev => [...prev, nova])
  } catch (err) {
    if (!handleUnauthorized(err)) setErro(err.message)
  }
}, [token, handleUnauthorized])
```
