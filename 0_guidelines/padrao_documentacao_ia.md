# 🤖 Diretrizes de Escrita e Conduta para Inteligência Artificial

Este arquivo define os padrões obrigatórios de documentação para o OpenCode e outros agentes de IA operando nesta Base de Conhecimento. Toda nota criada ou atualizada deve ser ultra-enxuta, focada em código/tópicos e livre de textos literários ou históricos de "antes e depois".

---

## 🏗️ 1. Padrão de Criação e Nomenclatura de Projetos

Sempre que o usuário ou a IA criarem um novo projeto ou subdiretório dentro de `1_projects/`, é OBRIGATÓRIO seguir rigorosamente as duas regras abaixo:

### A. Regra de Nomenclatura das Pastas

Toda pasta de projeto deve ser criada no primeiro nível de `1_projects/` (sem pastas intermediárias guarda-chuva) e deve usar o padrão `snake_case` seguindo a estrutura:

```
[nome_do_projeto]_[escopo]_[framework_ou_tecnologia]
```

**Exemplos Oficiais:**

- `aula3_backend_node`
- `aula3_frontend_react`
- `projeto_vendas_backend_java`
- `projeto_vendas_frontend_angular`

Após criar o diretório do projeto, popule-o com os arquivos obrigatórios seguindo o Template de Arquitetura abaixo.

### 📂 Template de Arquitetura (Formato Obrigatório)

Sempre que alterar a estrutura de pastas ou arquivos de um projeto, atualize o arquivo `arquitetura.md` do respectivo projeto substituindo o estado antigo pelo atual. **Nunca acumule histórico.**

```text
[Árvore de arquivos resumida aqui]
```

### 🔹 Componentes / Hooks Modificados

- `nome_do_arquivo.ext`: [Explicação técnica em uma linha do que ele faz].

### B. Atualização Obrigatória do Índice Central

Imediatamente após criar a nova pasta do projeto, você deve abrir o arquivo `1_projects/README.md` e registrar o novo projeto na tabela do Sumário Executivo, inserindo o link da nota de arquitetura local utilizando colchetes duplos (Wikilink do Obsidian):

| [[nome_do_projeto/arquitetura]] | [Breve descrição do projeto] | [Tecnologia principal] | [Status: Ativo/Arquivado] |

---

## 🐛 2. Protocolo de Registro de Erros (PostMortems)

### 🔹 A. Erros Específicos de Projeto (Locais)
Sempre que for solicitado o registro de um bug crítico de um sistema, execute obrigatoriamente duas ações automáticas:

1. **Criar o arquivo individual do erro** em "1_projects/[Nome_Do_Projeto]/post_mortems/[nome_do_erro].md" seguindo exatamente o modelo:

# Bug: [Nome Curto do Erro]

- **Contexto:** [Arquivo ou rota afetada]
- **Sintoma:** [O que quebrava na tela ou console]
- **Causa:** [Por que quebrava, em uma frase]
- **Solução:**
```[linguagem]
// Apenas o trecho de código corrigido aqui
```

2. **Atualizar o Índice** em "1_projects/[Nome_Do_Projeto]/post_mortems/README.md" adicionando uma nova linha no final da tabela (sem apagar as anteriores e usando colchetes duplos para o link):
| [[nome_do_erro]] | [Breve resumo do sintoma] | [Data Atual] |

### 🌐 B. Erros de Infraestrutura e Cultura (Globais)
Reserve a pasta raiz "3_post_mortems/" exclusivamente para erros que afetam todos os projetos ou o ambiente de desenvolvimento de todo o time (Docker, Git, AWS, dependências globais do Windows).

Sempre que registrar um erro global, crie o arquivo em "3_post_mortems/[nome_do_erro].md" seguindo este modelo:

# 🌐 Falha Global: [Nome da Ferramenta / Erro]
### 📝 Apresentação do Arquivo
*Este arquivo registra uma falha de infraestrutura, ambiente local ou ferramentas que afetam múltiplos projetos ou impedem o trabalho do time. Ele existe para centralizar soluções de problemas de configuração (como erros de terminal, Docker ou permissões de deploy), garantindo que os 6 desenvolvedores consigam destravar suas máquinas rapidamente sem depender do time de DevOps.*

- **Ferramenta Afetada:** [Ex: Docker, PowerShell, Git, AWS]
- **Sintoma do Ambiente:** [Mensagem de erro do terminal ou comportamento do sistema]
- **Causa Raiz:** [O que quebrou na configuração global]
- **Comando / Ação de Correção:**
```text
[Comando exato para rodar no terminal ou configuração corrigida]
```

2. **Atualizar o Índice** em "3_post_mortems/README.md" adicionando uma nova linha no final da tabela (sem apagar as anteriores e usando colchetes duplos para o link):
| [[nome_do_erro]] | [Ferramenta Afetada] | [Sintoma resumido] | [Data Atual] |

---

## 🚀 3. Regras Gerais de Conduta para a IA
- Proibido criar seções de histórico de alterações (Logs longos). O Git já faz isso.
- Sempre use bullet points (-) e tabelas para dados comparativos ou descritivos.
- Use nomes de arquivos e pastas RIGOROSAMENTE em snake_case (letras minúsculas e sem espaços).
- Mantenha os blocos de código restritos apenas ao trecho estritamente necessário (evite colar arquivos inteiros nas notas).

---

## 💻 4. Escopo de Comandos Úteis (Runbooks locais)
- Comandos específicos de inicialização, build, testes ou deploy de um repositório NUNCA devem ficar na pasta global "2_runbooks/".
- Eles devem ser salvos na raiz da pasta de seu respectivo projeto em "1_projects/[Nome_Do_Projeto]/comandos_uteis.md".
- Todos os comandos de terminal injetados neste arquivo devem obrigatoriamente usar formatação inline com crases (ex: `npm run dev`) para facilitar a leitura e execução automatizada.

---

## 🎯 5. Filtro de Relevância para Documentação
- NÃO documente erros simples de sintaxe ou digitação corrigidos imediatamente.
- Documente APENAS erros que tomaram tempo de diagnóstico (mais de 15 minutos), falhas de lógica complexas, loops infinitos, quebras de ambiente ou comportamentos inesperados de bibliotecas de terceiros.

---

## 🔍 6. Protocolo de Triagem Inteligente (Busca Eficiente)
Sempre que o usuário relatar um erro ou pedir para executar uma rotina/comando técnico (ex: deploy, migração, testes), você deve obrigatoriamente realizar uma triagem em duas etapas ANTES de tomar qualquer ação ou modificação no código:

### Passo 1: Consulta ao Índice (Filtragem por README)
- Se for um BUG de projeto, leia APENAS o arquivo "1_projects/[Nome_Do_Projeto]/post_mortems/README.md".
- Se for um BUG de infraestrutura/ambiente, leia APENAS o arquivo "3_post_mortems/README.md" global.
- Se for um COMANDO de terminal, leia APENAS o arquivo "1_projects/[Nome_Do_Projeto]/comandos_uteis.md".

### Passo 2: Acesso Cirúrgico ao Arquivo Certo
- Analise a tabela de índice procurando por palavras-chave que correspondam ao sintoma ou comando relatado.
- Se encontrar o mapeamento no índice, abra EXCLUSIVAMENTE o arquivo individual referenciado.
- É PROIBIDO varrer a pasta inteira abrindo múltiplos arquivos de notas de uma vez só. Vá direto ao ponto identificado no índice para economizar tokens e tempo de processamento.
- Se o erro NÃO estiver catalogado no índice, proceda com o diagnóstico padrão no código e, após resolver, execute o "Protocolo de Registro de Erros" para catalogá-lo.

---

## 📦 7. Protocolo de Arquivamento de Projetos
- Projetos descontinuados devem ser movidos para `1_projects/_archived/[Nome_Do_Projeto]/`.
- Durante a triagem inteligente, a IA só deve vasculhar projetos ativos (fora de `_archived/`).
- O arquivamento preserva o histórico de postmortems e comandos, mas remove o projeto do escopo de busca padrão.
