$ErrorActionPreference = 'Stop'

$mise = Join-Path $env:USERPROFILE '.local\bin\mise.exe'
if (-not (Test-Path -LiteralPath $mise -PathType Leaf)) {
    $mise = (Get-Command mise.exe -CommandType Application).Source
}

$user = [Security.Principal.WindowsIdentity]::GetCurrent().User.Value
$command = "& '" + $mise.Replace("'", "''") + "' upgrade; exit " + '$LASTEXITCODE'
$encoded = [Convert]::ToBase64String([Text.Encoding]::Unicode.GetBytes($command))
$action = New-ScheduledTaskAction -Execute (Join-Path $PSHOME 'powershell.exe') `
    -Argument "-NoProfile -NonInteractive -WindowStyle Hidden -EncodedCommand $encoded" `
    -WorkingDirectory $env:USERPROFILE
$trigger = New-ScheduledTaskTrigger -Daily -At '12:00 AM' -RandomDelay (New-TimeSpan -Hours 1)
$settings = New-ScheduledTaskSettingsSet -Hidden -StartWhenAvailable -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries
$principal = New-ScheduledTaskPrincipal -UserId $user -LogonType Interactive -RunLevel Limited

Register-ScheduledTask -TaskName "mise-upgrade-$user" -Action $action -Trigger $trigger `
    -Settings $settings -Principal $principal -Description 'Upgrade mise tools daily' -Force | Out-Null
