# Daily tool upgrades

Copy this folder to mise's `conf.d/upgrades` directory. Add `"upgrades"` to the
`env` list in `miserc.local.toml` and run `mise bootstrap`. Rerun bootstrap to
refresh the schedule.

The daily job runs `mise upgrade` from your home directory. Mise resolves
moving versions such as `latest`, `stable`, `24`, and `1` against the config
already on the machine. The job never pulls a config repo or runs bootstrap.
Mise uses your `minimum_release_age` setting, which defaults to 24 hours, and
its default pruning policy for replaced versions.

## Linux

Bootstrap copies the service and timer to `~/.config/systemd/user/`. If the
user systemd instance is reachable, the hook reloads it and enables
`mise-upgrade.timer`. The timer runs daily with up to an hour of random delay
and catches up after missed runs. The service runs `~/.local/bin/mise` at
reduced CPU and I/O priority.

Check the timer with `systemctl --user status mise-upgrade.timer` and read the
logs with `journalctl --user -u mise-upgrade.service`. If bootstrap skips the
timer, rerun it from a session with access to the user systemd instance.
Use `loginctl enable-linger` to keep that instance running after logout.

## Windows

Bootstrap registers `mise-upgrade-<user SID>` under your account at limited
privilege. It looks for `%USERPROFILE%\.local\bin\mise.exe` first, then searches
PATH. The hidden task runs with a hidden PowerShell window while you are
logged in. It runs daily with up to an hour of random delay and can catch up
after a missed start when your session is available.

Check Last Run Result in Task Scheduler for the exit code.
