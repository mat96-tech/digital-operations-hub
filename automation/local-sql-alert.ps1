#requires -Version 5.1
<#
Digital Operations Hub - aviso local de negocios sin proximo paso.

Solo lectura sobre SQL Server local. Usa autenticacion integrada de Windows.
No modifica SQL Server ni HubSpot y no requiere conectores de Power Automate.
Compatible con Windows PowerShell 5.1.
#>

$ErrorActionPreference = 'Stop'

$dataDirectory = Join-Path $env:LOCALAPPDATA 'DigitalOperationsHub\Automation'
$logDirectory = Join-Path $dataDirectory 'Logs'
$statePath = Join-Path $dataDirectory 'alert-state.txt'
$runLogPath = Join-Path $logDirectory 'run.log'
$alertLogPath = Join-Path $logDirectory 'alerts.log'

New-Item -ItemType Directory -Path $logDirectory -Force | Out-Null

function Write-LocalLog {
    param(
        [Parameter(Mandatory = $true)][string]$Path,
        [Parameter(Mandatory = $true)][string]$Level,
        [Parameter(Mandatory = $true)][string]$Message
    )

    $timestamp = (Get-Date).ToString('yyyy-MM-dd HH:mm:ss')
    Add-Content -LiteralPath $Path -Value "$timestamp [$Level] $Message" -Encoding UTF8
}

function Show-LocalAlert {
    param([Parameter(Mandatory = $true)][string]$Message)

    Add-Type -AssemblyName System.Windows.Forms
    Add-Type -AssemblyName System.Drawing

    $icon = New-Object System.Windows.Forms.NotifyIcon
    try {
        $icon.Icon = [System.Drawing.SystemIcons]::Information
        $icon.BalloonTipTitle = 'Digital Operations Hub'
        $icon.BalloonTipText = $Message
        $icon.Visible = $true
        $icon.ShowBalloonTip(10000)
        Start-Sleep -Seconds 8
    }
    finally {
        $icon.Visible = $false
        $icon.Dispose()
    }
}

$connectionString = 'Data Source=localhost;Initial Catalog=DigitalOperationsHub;Integrated Security=True;Encrypt=True;TrustServerCertificate=True;Application Name=DigitalOperationsHubLocalAlert;Connect Timeout=15'
$query = @'
SELECT DealKey, PipelineStage, SourceSystem
FROM sales.Deal
WHERE ClosedDate IS NULL
  AND NextStepAt IS NULL
ORDER BY DealKey;
'@

$connection = $null
$command = $null
$reader = $null
$deals = New-Object System.Collections.Generic.List[object]
$queryFailed = $false

try {
    $connection = New-Object System.Data.SqlClient.SqlConnection
    $connection.ConnectionString = $connectionString
    $connection.Open()

    $command = $connection.CreateCommand()
    $command.CommandText = $query
    $command.CommandTimeout = 30
    $reader = $command.ExecuteReader()

    while ($reader.Read()) {
        $sourceSystem = 'N/D'
        if (-not $reader.IsDBNull(2)) {
            $sourceSystem = [string]$reader.GetValue(2)
        }

        $deals.Add([pscustomobject]@{
            DealKey = [int]$reader.GetValue(0)
            PipelineStage = [string]$reader.GetValue(1)
            SourceSystem = $sourceSystem
        })
    }
}
catch {
    $queryFailed = $true
    Write-LocalLog -Path $runLogPath -Level 'ERROR' -Message "No se pudo consultar DigitalOperationsHub. $($_.Exception.Message)"
}
finally {
    if ($reader) { $reader.Dispose() }
    if ($command) { $command.Dispose() }
    if ($connection) {
        if ($connection.State -ne [System.Data.ConnectionState]::Closed) {
            $connection.Close()
        }
        $connection.Dispose()
    }
}

if ($queryFailed) {
    exit 1
}

$today = (Get-Date).ToString('yyyy-MM-dd')
$alreadyAlertedToday = @{}

if (Test-Path -LiteralPath $statePath) {
    foreach ($line in Get-Content -LiteralPath $statePath) {
        $parts = $line -split '\|', 2
        if ($parts.Count -eq 2 -and $parts[0] -eq $today) {
            $alreadyAlertedToday[$parts[1]] = $true
        }
    }
}

$newDeals = New-Object System.Collections.Generic.List[object]
foreach ($deal in $deals) {
    $dealId = [string]$deal.DealKey
    if (-not $alreadyAlertedToday.ContainsKey($dealId)) {
        $newDeals.Add($deal)
    }
}

Write-LocalLog -Path $runLogPath -Level 'INFO' -Message "Consulta completada. Negocios abiertos sin proximo paso: $($deals.Count). Alertas nuevas de hoy: $($newDeals.Count)."

if ($newDeals.Count -eq 0) {
    Write-LocalLog -Path $runLogPath -Level 'INFO' -Message 'No hay alertas nuevas para mostrar.'
    exit 0
}

$count = $newDeals.Count
$message = "$count negocio(s) abierto(s) sin proximo paso. Revisar Power BI."
try {
    Show-LocalAlert -Message $message
    foreach ($deal in $newDeals) {
        $dealId = [string]$deal.DealKey
        Add-Content -LiteralPath $statePath -Value "$today|$dealId" -Encoding UTF8
        Write-LocalLog -Path $alertLogPath -Level 'ALERT' -Message "DealKey=$dealId; PipelineStage=$($deal.PipelineStage); SourceSystem=$($deal.SourceSystem)"
    }
    Write-LocalLog -Path $runLogPath -Level 'INFO' -Message 'Notificacion de Windows solicitada.'
}
catch {
    Write-LocalLog -Path $runLogPath -Level 'ERROR' -Message "No se pudo completar la notificacion local. $($_.Exception.Message)"
    exit 1
}

exit 0
