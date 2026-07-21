# 🎨 Guia de Estilo e Code Review

### 📝 Apresentação do Arquivo
*Define as regras de qualidade, formatação e boas práticas de Clean Code adotadas pela equipe. Para a IA, este arquivo serve como manual de conduta — o OpenCode deve ler estas regras antes de sugerir ou escrever qualquer linha de código.*

## Checklist de Code Review

- Nomes de variáveis e funções em português (padrão do time)
- Funções com responsabilidade única (< 30 linhas)
- Nenhum `fetch` direto em componentes — sempre via hook → service → apiFetch
- Imports organizados: React → libs externas → componentes internos
- CSS co-localizado com o componente (`.style.css` na mesma pasta) — componentes que usam exclusivamente Tailwind inline (ex: `MainHeader/`, `icons/`) dispensam `.style.css`
- Sem `console.log` em produção

## Ferramentas

| Ferramenta | Propósito |
| :--- | :--- |
| ESLint (`eslint.config.js`) | Regras de estilo e hooks do React |
| Tailwind CSS v4 | Utilitários de estilo globais |
| CSS Modules | Estilos específicos por componente |

## Regras de Submissão

- Todo PR precisa de 1 approve antes do merge
- `npm run lint` deve passar limpo
- `npm run build` não deve quebrar
