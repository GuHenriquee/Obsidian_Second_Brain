param (
    [string]$NomeProjeto
)

if (-not $NomeProjeto) {
    Write-Error "Forneça o nome base do projeto."
    exit 1
}

$PathRoot = ".\segundo_cerebro\1_projects"

# Define os sufixos exatos mapeados no seu modelo corporativo
$Modulos = @(
    @{ Sufixo = "backend_node"; Nome = "Backend API" },
    @{ Sufixo = "frontend_react"; Nome = "Frontend SPA" }
)

foreach ($mod in $Modulos) {
    # Monta o nome da pasta idêntico ao padrão da aula3 (ex: sys_controle_gastos_backend_node)
    $NomePastaFinal = "$NomeProjeto`_" + $mod.Sufixo
    $PathModulo = "$PathRoot\$NomePastaFinal"
    
    # Cria a estrutura de pastas física
    New-Item -ItemType Directory -Path "$PathModulo\post_mortems" -Force | Out-Null
    
    # Cria os templates de documentação isolados por ecossistema
    "# 🏗️ Arquitetura - " + $mod.Nome | Out-File -FilePath "$PathModulo\arquitetura.md" -Encoding utf8
    "# 💡 Contexto de Negócio" | Out-File -FilePath "$PathModulo\contexto_negocio.md" -Encoding utf8
    "# 🔑 Variáveis de Ambiente (.env)" | Out-File -FilePath "$PathModulo\variaveis_ambiente.md" -Encoding utf8
    "# 🛠️ Comandos Úteis" | Out-File -FilePath "$PathModulo\comandos_uteis.md" -Encoding utf8
    "# 🚨 Índice de PostMortems`n| Link | Sintoma | Solução | Status |" | Out-File -FilePath "$PathModulo\post_mortems\README.md" -Encoding utf8
}

Write-Host "✅ Pastas criadas com sucesso seguindo o padrão rígido da aula3!"