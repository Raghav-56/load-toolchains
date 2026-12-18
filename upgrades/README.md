# upgrades

Add `"upgrades"` to the `env` list in `~/.config/mise/miserc.local.toml` and run
`mise bootstrap` to set up daily tool upgrades without admin access. Rerun
bootstrap to refresh the schedule.

The scheduled command is `mise upgrade`. It runs from your home directory
with the mise configuration already on the machine and updates tools with
moving versions such as `latest`, `stable`, `24`, and `1`. It uses your
mise release-age setting (24 hours by default) and mise's default pruning
of replaced versions. The scheduled run does not pull or apply configuration.

## Linux

Bootstrap copies the service and timer into `~/.config/systemd/user/`. If the
user systemd instance is reachable, the hook reloads it and enables
`mise-upgrade.timer`. The timer runs daily with up to an hour of random delay
and catches up after missed runs. The service uses `~/.local/bin/mise` and
runs at reduced CPU and I/O priority.

Check the timer with `systemctl --user status mise-upgrade.timer` and read
logs with `journalctl --user -u mise-upgrade.service`. If the user systemd
instance is unavailable, rerun bootstrap from a session where it is reachable.
Use `loginctl enable-linger` if you want the timer to run without a login
session.

## Windows

Bootstrap creates or updates a Scheduled Task named `mise-upgrade-<user SID>`.
It runs under your account at limited privilege while you are logged in, with
a hidden window. The task runs daily with up to an hour of random delay and
can run after a missed start when your session is available. Registration
looks for `%USERPROFILE%\.local\bin\mise.exe` first, then searches PATH.

Check the exit code under Last Run Result in Task Scheduler. The History tab
shows execution events when task history is enabled.
