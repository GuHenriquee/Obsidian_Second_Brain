# 💼 Contexto de Negócio — Projeto React Aula3

### 📝 Apresentação do Arquivo
*Explica o que o sistema faz, qual problema resolve e quem é o usuário final. Ele existe porque a engenharia de software eficaz depende de entender o contexto: tanto desenvolvedores quanto a IA programam funções e componentes muito melhores e mais coerentes quando sabem o propósito real daquela funcionalidade para o cliente.*

## O que é o sistema?
App web full-stack de checklist para organizar estudos e tarefas pessoais. O usuário cria, edita, conclui e remove tarefas, separadas automaticamente entre "Para estudar" e "Concluído".

## Público-alvo
Estudantes e profissionais que querem organizar suas atividades diárias com uma interface moderna, responsiva e visualmente agradável (dark mode + glassmorphism).

## Funcionalidades principais

- **Cadastro e login** com email/senha via Supabase Auth (JWT)
- **CRUD de tarefas** com descrição obrigatória e prazo opcional
- **Separação automática** entre pendentes e concluídas na interface
- **Painel de perfil** com dados do usuário logado
- **Persistência de sessão** via token JWT no localStorage
- **Interface dark mode** com efeito glassmorphism e gradientes purple/indigo

## Fluxo principal do usuário

1. Usuário se cadastra com nome, email e senha → redirecionado ao login
2. Faz login e recebe token JWT (salvo em localStorage)
3. Visualiza tarefas em duas seções: "Para estudar" e "Concluído"
4. Adiciona tarefa via FAB → modal com formulário (descrição + prazo)
5. Edita, conclui (toggle) ou exclui tarefas inline
6. Acessa /dashboard para ver dados do perfil (email, ID, datas)
7. Faz logout → token removido, redirecionado ao login

## Dependências de negócio
- Conexão com internet obrigatória (Supabase é cloud)
- Backend Express rodando em `localhost:3000`
