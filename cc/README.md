# cc

A C and C++ toolchain from the operating system's package manager, declared in `[bootstrap.packages]`.

| OS | Packages |
|---|---|
| Linux (Debian, Ubuntu) | `apt:build-essential` (gcc, g++, make, libc headers), `apt:clang`, `apt:pkg-config` |
| Windows | `winget:LLVM.LLVM` |

**This component needs sudo (apt) or a UAC prompt (winget).** mise does not bypass either. Which hosts install it is up to whoever drives the setup; a host without sudo should leave it out.

## Visual Studio Build Tools (Windows, not automated)

Rust on windows-msvc and most native Node modules need the MSVC linker. The Build Tools installer needs the C++ workload added with installer arguments:

```powershell
winget install --id Microsoft.VisualStudio.2022.BuildTools --override "--passive --wait --add Microsoft.VisualStudio.Workload.VCTools --includeRecommended"
```

mise's winget manager passes only `--id`, `--exact` and an optional `--version`, with no way to add `--override`, so this file does not declare it. A bare `winget:Microsoft.VisualStudio.2022.BuildTools` entry would install the installer shell without the workload, which is not useful. Run the command above by hand.

## Install

By hand: `sudo apt-get install build-essential clang pkg-config`.

With mise, copy this folder to `~/.config/mise/conf.d/cc/`, add `cc` to `env` in `~/.config/mise/miserc.local.toml`, then:

```sh
mise bootstrap --dry-run      # prints the sudo apt-get command
mise bootstrap
```

## Check

```sh
mise bootstrap packages status
gcc --version && clang --version && pkg-config --version
```

## Remove

mise never uninstalls these. Use `sudo apt-get remove ...` or `winget uninstall LLVM.LLVM`.

## Windows note

The first `winget` call on a machine asks you to accept the Microsoft Store source agreements. mise reports that as a failure of `winget list`. Run `winget list --accept-source-agreements` once by hand (CI does the same).
