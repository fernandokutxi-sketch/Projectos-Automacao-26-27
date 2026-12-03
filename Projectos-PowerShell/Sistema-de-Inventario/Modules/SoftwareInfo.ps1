# MODULO: SOFTWARE INSTALADO
# ==========================================
# FUNÇÃO: Get-SoftwareInfo
# OBJECTIVO: Recolher informações sobre os programas
# instalados no computador através do Registo do Windows.
# ==========================================================

function Get-SoftwareInfo {
    # ------------------------------------------------------
    # 1. DEFINIR OS CAMINHOS DO REGISTO DO WINDOWS
    # ------------------------------------------------------
    # Criamos um Array (@) para guardar os caminhos onde o Windows regista as informações dos programas.

    $Paths = @(
        # Programas de 64 bits instalados para todos os utilizadores
        "HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*"
        # Programas de 32 bits num Windows de 64 bits
        "HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*"
        # Programas instalados apenas para o utilizador actual
        "HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*"
    )
    # ------------------------------------------------------
    # 2. RECOLHER AS INFORMAÇÕES DOS PROGRAMAS
    # ------------------------------------------------------
    # O foreach percorre todos os caminhos guardados em $Paths. Em cada repetição, o caminho actual é guardado em $Path.
  
    $Software = foreach ($Path in $Paths) {   # Get-ItemProperty consulta as propriedades   existentes nos caminhos do Registo do Windows.
       
        Get-ItemProperty -Path $Path -ErrorAction SilentlyContinue |    # SilentlyContinue ignora erros e continua a execução caso algum caminho não esteja disponível.

        Where-Object {                  # 3. FILTRAR OS REGISTOS ENCONTRADOS
                    $_.DisplayName      # Where-Object filtra os objectos recebidos.   # $_ representa o objecto que está a ser analisado.
        }         |                      # DisplayName contém o nome do programa.  # Se estiver vazio ou nulo, o registo é excluído.
        
        select-object @{    #select-object cria um novo objecto com as propriedades desejadas.
            Name = 'Nome do Software'; Expression = { $_.DisplayName } } , # DisplayName contém o nome do programa.
            @{ Name = 'Versão'; Expression = { $_.DisplayVersion } } ,      # DisplayVersion contém a versão do programa.
            @{ Name = 'Fabricante'; Expression = { $_.Publisher } } ,       # Publisher contém o fabricante do programa.
            @{ Name = 'Data de Instalação'; Expression = { [datetime]::ParseExact($_.InstallDate, 'yyyyMMdd', $null).ToString('dd-MM-yyyy') } }  # InstallDate contém a data de instalação do programa.
        
    }
    # return devolve os programas recolhidos pela função.
    return $Software
}

Get-SoftwareInfo
