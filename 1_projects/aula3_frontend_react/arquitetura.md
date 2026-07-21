# Padrão Arquitetural React — Aula 3 (Frontend)

Aplica a [[padroes_codigo]] no projeto `checklist-frontend`.

### 📂 Mapa de Pastas Atualizado

```text
src/
├── App.jsx
├── main.jsx
├── index.css
├── services/
│   ├── api.js              # Wrapper centralizado de fetch com token JWT e tratamento 401
│   ├── authService.js      # login() e cadastro() via POST
│   ├── todoService.js      # CRUD de tarefas via /tarefas
│   └── userService.js      # fetchPerfil() via GET /perfil
├── hooks/
│   ├── useAuth.js          # Gerencia token no estado + localStorage, expõe login/logout/cadastro
│   ├── useTodos.js         # CRUD com loading/error/401, usado pelo ChecklistPage
│   └── usePerfil.js        # Carrega perfil do usuário com loading/error/401
├── pages/
│   ├── Login.jsx           # UI pura — recebe login como prop do useAuth
│   ├── Cadastro.jsx        # UI pura — importa authService diretamente
│   ├── Dashboard.jsx       # UI pura — usa usePerfil
│   └── ChecklistPage.jsx   # UI pura — usa useTodos
└── components/
    ├── Button/             # Botão reutilizável com variantes
    ├── ChecklistsWrapper/  # Wrapper de grid para lista de checklists
    ├── Container/          # Wrapper centralizado de layout
    ├── Dialog/             # Modal para formulário de tarefa
    ├── FabButton/          # Botão flutuante de adicionar
    ├── Footer/             # Rodapé com FAB e Dialog
    ├── Header/             # Cabeçalho da página
    ├── Heading/            # Título principal
    ├── icons/              # Conjunto de ícones SVG
    ├── MainHeader/         # NavBar com links + botão Sair
    ├── SubHeading/         # Subtítulo
    ├── TextInput/          # Input de texto reutilizável
    ├── TodoForm/           # Formulário de criação/edição (React 19 form action)
    ├── ToDoItem/           # Item individual com toggle, editar e deletar
    └── ToDoList/           # Lista de tarefas
```

### 🔹 Fluxo de Dados

```
Componente (UI)
  ↓ chama
Hook (estado + loading/error/401)
  ↓ chama
Service (requisição pura)
  ↓ chama
apiFetch (wrapper fetch com token JWT)
```

- Nenhum componente importa `fetch` diretamente
- Bugs corrigidos neste projeto: [[erros_resolvidos]]
