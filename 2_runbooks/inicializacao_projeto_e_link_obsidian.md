# Tutorial: Inicialização de Projeto e Link Simbólico com o Obsidian

### 📝 Apresentação do Arquivo
*Passo a passo para configurar um novo projeto no ecossistema, criar os diretórios e estabelecer o link simbólico (Junction) entre a área de trabalho e o vault do Obsidian.*

---

## Pré-requisitos

- Windows 10/11
- PowerShell 5.1+
- Obsidian instalado com vault em `C:\Users\Gustavo Henrique\Documents\Obsidian Vault`

---

## Passo 1: Criar os diretórios dos projetos

```powershell
mkdir gastotech_frontend
mkdir gastotech_backend
```

Cada diretório conterá o código-fonte do respectivo projeto (frontend React e backend Node).

---

## Passo 2: Criar o link simbólico (Junction) com o Obsidian

```powershell
New-Item -ItemType Junction -Path '.\segundo_cerebro' -Value 'C:\Users\Gustavo Henrique\Documents\Obsidian Vault\Cerebro_dev'
```

Este comando cria uma **Junction** (link simbólico de diretório no Windows) que faz com que a pasta `.\segundo_cerebro` dentro do seu workspace aponte diretamente para `Cerebro_dev` dentro do vault do Obsidian.

**Vantagens:**
- O Obsidian enxerga os arquivos normalmente dentro do vault
- O OpenCode enxerga os arquivos via `.\segundo_cerebro` sem precisar de caminho absoluto
- Alterações em qualquer lado refletem no outro (é o mesmo diretório)

---

## Passo 3: Copiar o orquestrador OpenCode

```powershell
Copy-Item '.\segundo_cerebro\0_guidelines\opencodeinst.md' -Destination '.\.opencodeinst'
```

Isso copia as instruções do orquestrador multi-agente (`@triagem`, `@opensec`, `@escrivao`, `@react`, `@node`) para a raiz do workspace, permitindo que o OpenCode carregue as personas automaticamente.

---

## Verificação

Para confirmar que tudo funcionou:

```powershell
# Verificar a junction
Get-Item .\segundo_cerebro | Select-Object Target, LinkType

# Verificar o orquestrador
Get-Content .\.opencodeinst -Head 5
```
