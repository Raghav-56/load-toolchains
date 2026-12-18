# Let programs outside an activated PowerShell (Git Bash, editors, apps) find
# the tools mise manages: add mise's shims directory to the user PATH. Added
# at the end, once, so the entries before it keep their order. Copies of the
# same tools from other installers earlier on PATH still win; remove them.
# Safe to run again. New processes see the change.
$ErrorActionPreference = 'Stop'

$data = if ($env:MISE_DATA_DIR) { $env:MISE_DATA_DIR } else { Join-Path $env:LOCALAPPDATA 'mise' }
$shims = Join-Path $data 'shims'

$current = [Environment]::GetEnvironmentVariable('Path', 'User')
$entries = @($current -split ';' | Where-Object { $_ -ne '' })
if (-not ($entries | Where-Object { $_.TrimEnd('\') -eq $shims })) {
    [Environment]::SetEnvironmentVariable('Path', (($entries + $shims) -join ';'), 'User')
    Write-Output "cli: user PATH ends with $shims"
}
