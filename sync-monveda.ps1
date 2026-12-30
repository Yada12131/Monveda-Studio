param(
    [switch]$Watch,
    [int]$IntervalSeconds = 30,
    [switch]$TailOnly,
    [switch]$NoOpen
)

$ErrorActionPreference = 'Continue'
$repoDir = $PSScriptRoot
$logFile = Join-Path $repoDir 'sync.log'

if (-not (Test-Path $logFile)) {
    New-Item -Path $logFile -ItemType File -Force | Out-Null
}

if ($TailOnly) {
    Write-Host "=== Monveda Studio — Logs en tiempo real ($logFile) ===" -ForegroundColor Cyan
    Write-Host "Presiona Ctrl+C para salir.`n" -ForegroundColor DarkGray
    Get-Content -Path $logFile -Encoding UTF8 -Tail 50 -Wait
    exit 0
}

$gitCmd = Get-Command git -ErrorAction SilentlyContinue
if ($gitCmd) {
    $gitExe = $gitCmd.Source
} elseif (Test-Path 'C:\Program Files\Git\cmd\git.exe') {
    $gitExe = 'C:\Program Files\Git\cmd\git.exe'
} else {
    $msg = "[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] ERROR: No se encontro Git instalado en el sistema."
    Add-Content -Path $logFile -Value $msg -Encoding UTF8
    Write-Host $msg -ForegroundColor Red
    exit 1
}

function Write-Log {
    param(
        [string]$Text,
        [string]$Color = 'Gray'
    )
    $line = "[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] $Text"
    Add-Content -Path $logFile -Value $line -Encoding UTF8
    Write-Host $line -ForegroundColor $Color
}

function Invoke-SyncCycle {
    Push-Location $repoDir
    try {
        Add-Content -Path $logFile -Value ('=' * 64) -Encoding UTF8
        Write-Log "Iniciando sincronizacion de Monveda Studio ($repoDir)" 'Cyan'

        $branch = (& $gitExe rev-parse --abbrev-ref HEAD 2>&1) -join "`n"
        Write-Log "Rama actual: $branch" 'White'

        $fetchOut = (& $gitExe fetch origin main 2>&1) -join "`n"
        if ($LASTEXITCODE -ne 0) {
            Write-Log "ERROR en git fetch: $fetchOut" 'Red'
            return $false
        }
        if ($fetchOut) { Write-Log "Fetch: $fetchOut" 'DarkGray' }

        $dirty  = (& $gitExe status --porcelain 2>&1)
        $behind = (& $gitExe rev-list --count HEAD..origin/main 2>&1)
        $ahead  = (& $gitExe rev-list --count origin/main..HEAD 2>&1)
        Write-Log "Estado vs origin/main -> pendientes por bajar: $behind | commits locales sin subir: $ahead" 'Yellow'

        if ($dirty) {
            Write-Log "AVISO: Hay cambios locales sin confirmar. Se omite git pull para no sobrescribir trabajo:" 'Yellow'
            foreach ($item in $dirty) {
                Write-Log "  $item" 'DarkYellow'
            }
        } elseif ([int]$behind -gt 0) {
            $pullOut = (& $gitExe pull --ff-only origin main 2>&1) -join "`n"
            if ($LASTEXITCODE -ne 0) {
                Write-Log "ERROR en git pull: $pullOut" 'Red'
                return $false
            }
            Write-Log "Cambios descargados correctamente: $pullOut" 'Green'
        } else {
            Write-Log "Sin cambios nuevos en origin/main (Already up to date)." 'Green'
        }

        $lastCommit = (& $gitExe log -n 1 --oneline 2>&1) -join "`n"
        Write-Log "Ultimo commit local: $lastCommit" 'Cyan'
        Write-Log "Sincronizacion finalizada." 'Green'
        return $true
    } finally {
        Pop-Location
    }
}

if ($Watch) {
    Write-Host "=== Monveda Studio — Sincronizacion automatica en tiempo real (cada ${IntervalSeconds}s) ===" -ForegroundColor Magenta
    Write-Host "Archivo de log: $logFile | Presiona Ctrl+C para detener.`n" -ForegroundColor DarkGray
    while ($true) {
        Invoke-SyncCycle | Out-Null
        Write-Log "Esperando ${IntervalSeconds}s para la proxima verificacion..." 'DarkGray'
        Start-Sleep -Seconds $IntervalSeconds
    }
} else {
    $ok = Invoke-SyncCycle
    if (-not $NoOpen) {
        Start-Process powershell.exe -ArgumentList '-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', $PSCommandPath, '-TailOnly'
    }
    if (-not $ok) { exit 1 }
}
