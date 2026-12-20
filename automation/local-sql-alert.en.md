# Local automation — Open deals without a next step

[English README](../README.en.md) · [Spanish guide](local-sql-alert.md)

## Purpose and scope

The local alert checks the `DigitalOperationsHub` SQL Server database for open deals with no next-step date. PowerShell runs a read-only query and Windows Task Scheduler runs the task daily at 09:00 local time.

The alert groups newly detected deals and avoids repeating the same deal within the same day. It records the outcome locally. It does not create HubSpot tasks, change deal stages, approve documents or write to SQL business records.

## Requirements

- Windows PowerShell 5.1.
- A running local SQL Server instance with the demonstration database.
- A Windows user able to read the demonstration database.
- An active Windows session for the local notification.

## Installation and manual check

1. Keep `local-sql-alert.ps1`, `install-local-sql-alert.ps1` and `install-local-sql-alert.cmd` together in a stable local folder.
2. Run `install-local-sql-alert.cmd` and check the reported result.
3. In Windows Task Scheduler, locate **Digital Operations Hub - alerta local**.
4. Run the task manually if you want to check the local execution.

The installer registers the task for the current Windows user. The computer, SQL Server and the configured session must be available for the scheduled run.

## Logs and validation

The local log directory is `%LOCALAPPDATA%\DigitalOperationsHub\Automation\Logs`. Review `run.log` for execution results and `alerts.log` for alert records. Daily state is stored in `%LOCALAPPDATA%\DigitalOperationsHub\Automation\alert-state.txt`.

The user reported a scheduled 09:00 run with result `0x0`. The supplied log recorded a completed query, one open deal without a next step, one new alert and a Windows notification request. The request confirms the notification was requested, not that it was visibly received.

## Limitations

The task depends on the local computer and the configured user session. The demonstration uses synthetic data and requires human follow-up. It does not depend on Power Automate Premium.
