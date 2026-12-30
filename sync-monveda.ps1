param(
    [switch]$NoOpen
)

$ErrorActionPreference = 'Continue'
$repoDir = $PSScriptRoot
$logFile = Join-Path $repoDir 'sync.log'

$gitCmd = Get-Command git -ErrorAction SilentlyContinue
if ($gitCmd) {
    $gitExe = $gitCmd.Source
} elseif (Test-Path 'C:\Program Files\Git\cmd\git.exe') {
    $gitExe = 'C:\Program Files\Git\cmd\git.exe'
} else {
    $msg = "[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] ERROR: No se encontro Git instalado en el sistema."
    Add-Content -Path $logFile -Value $msg -Encoding UTF8
    Write-Error $msg
    exit 1
}

function Write-Log {
    param([string]$Text)
    $line = "[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] $Text"
    Add-Content -Path $logFile -Value $line -Encoding UTF8
    Write-Output $line
}

Push-Location $repoDir
try {
    Add-Content -Path $logFile -Value ('=' * 64) -Encoding UTF8
    Write-Log "Iniciando sincronizacion de Monveda Studio ($repoDir)"

    $branch = (& $gitExe rev-parse --abbrev-ref HEAD 2>&1) -join "`n"
    Write-Log "Rama actual: $branch"

    $fetchOut = (& $gitExe fetch origin main 2>&1) -join "`n"
    if ($LASTEXITCODE -ne 0) {
        Write-Log "ERROR en git fetch: $fetchOut"
        exit 1
    }
    if ($fetchOut) { Write-Log "Fetch: $fetchOut" }

    $dirty = (& $gitExe status --porcelain 2>&1)
    $behind = (& $gitExe rev-list --count HEAD..origin/main 2>&1)
    $ahead  = (& $gitExe rev-list --count origin/main..HEAD 2>&1)
    Write-Log "Estado vs origin/main -> pendientes por bajar: $behind | commits locales sin subir: $ahead"

    if ($dirty) {
        Write-Log "AVISO: Hay cambios locales sin confirmar. Se omite git pull para no sobrescribir trabajo:"
        foreach ($item in $dirty) {
            Write-Log "  $item"
        }
    } else {
        $pullOut = (& $gitExe pull --ff-only origin main 2>&1) -join "`n"
        if ($LASTEXITCODE -ne 0) {
            Write-Log "ERROR en git pull: $pullOut"
            exit 1
        }
        Write-Log "Resultado git pull: $pullOut"
    }

    $lastCommit = (& $gitExe log -n 1 --oneline 2>&1) -join "`n"
    Write-Log "Ultimo commit local: $lastCommit"
    Write-Log "Sincronizacion finalizada."
} finally {
    Pop-Location
}

if (-not $NoOpen) {
    Start-Process notepad.exe -ArgumentList $logFile
}
