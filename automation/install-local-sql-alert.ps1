#requires -Version 5.1
<#
Instala la alerta local de Digital Operations Hub para el usuario actual.
Ejecutar desde una carpeta que contenga este archivo y local-sql-alert.ps1.
#>
[CmdletBinding()]
param(
    [ValidatePattern('^([01]\d|2[0-3]):[0-5]\d$')]
    [string]$DailyAt = '09:00'
)

$ErrorActionPreference = 'Stop'
$taskName = 'Digital Operations Hub - alerta local'
$sourceScript = Join-Path $PSScriptRoot 'local-sql-alert.ps1'
$automationDirectory = Join-Path $env:LOCALAPPDATA 'DigitalOperationsHub\Automation'
$installedScript = Join-Path $automationDirectory 'local-sql-alert.ps1'

if (-not (Test-Path -LiteralPath $sourceScript -PathType Leaf)) {
    throw "No se encontró local-sql-alert.ps1 en la misma carpeta que este instalador: $PSScriptRoot"
}

$taskCmdlet = Get-Command -Name Register-ScheduledTask -ErrorAction SilentlyContinue
if (-not $taskCmdlet) {
    throw 'No se encontró el componente Programador de tareas de Windows.'
}

New-Item -ItemType Directory -Path (Join-Path $automationDirectory 'Logs') -Force | Out-Null
Copy-Item -LiteralPath $sourceScript -Destination $installedScript -Force

$powerShellExe = Join-Path $env:SystemRoot 'System32\WindowsPowerShell\v1.0\powershell.exe'
$arguments = '-NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File "{0}"' -f $installedScript
$runAt = [datetime]::ParseExact($DailyAt, 'HH:mm', [System.Globalization.CultureInfo]::InvariantCulture)
$action = New-ScheduledTaskAction -Execute $powerShellExe -Argument $arguments
$trigger = New-ScheduledTaskTrigger -Daily -At $runAt
$principal = New-ScheduledTaskPrincipal -UserId "$env:USERDOMAIN\$env:USERNAME" -LogonType Interactive -RunLevel Limited
$settings = New-ScheduledTaskSettingsSet -StartWhenAvailable -ExecutionTimeLimit (New-TimeSpan -Minutes 5)

Register-ScheduledTask -TaskName $taskName -Action $action -Trigger $trigger -Principal $principal -Settings $settings -Description 'Consulta SQL local de solo lectura y avisa sobre negocios abiertos sin próximo paso.' -Force | Out-Null

Write-Host ''
Write-Host 'Instalación completada.' -ForegroundColor Green
Write-Host "Tarea: $taskName"
Write-Host "Horario diario: $DailyAt (hora local de Windows)"
Write-Host "Script instalado en: $installedScript"
Write-Host ''
Write-Host 'Para comprobarla ahora: abre Programador de tareas, busca la tarea y pulsa Ejecutar.'
Write-Host 'La notificación requiere que tu sesión de Windows esté iniciada y SQL Server funcionando.'
