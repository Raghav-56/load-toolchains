# cli

Everyday command-line tools, installed by mise `[tools]`.

| Tool | mise name | linux-x64 | linux-arm64 | windows-x64 |
|---|---|---|---|---|
| gh | `github-cli` (alias `gh`) | yes | yes | yes |
| ripgrep | `ripgrep` | yes | yes | yes |
| fd | `fd` | yes | yes | yes |
| fzf | `fzf` | yes | yes | yes |
| zoxide | `zoxide` | yes | yes | yes |
| eza | `eza` | yes | yes | winget |
| neovim | `aqua:neovim/neovim` | yes | yes | yes |
| jq | `jq` | yes | yes | yes |

**eza.** The mise registry's aqua backend for eza is Linux-only. Its fallbacks build from source and need Rust and MSVC. So `eza` has `os = ["linux"]` under `[tools]`, and Windows installs `winget:eza-community.eza` from `[bootstrap.packages]` (a UAC prompt may appear).

**neovim.** The registry lists the vfox plugin first. The file names `aqua:neovim/neovim` so the install comes straight from Neovim's release assets. mise puts it in a directory named `aqua-neovim-neovim`.

These platform rows were checked with `mise lock --platform linux-x64,linux-arm64,windows-x64`, and the tools were installed and run on linux-arm64.

## Versions

The specs are `latest`. loadout ships no lock files today, so each install takes the newest release and `mise upgrade` (the `upgrades` Component) moves to the next one.

## Windows PATH

A hook adds `%LOCALAPPDATA%\mise\shims` to the end of the user PATH, so Git Bash, editors and other programs outside an activated PowerShell find these tools. Copies from other installers (cargo, WinGet, Chocolatey) that come earlier on PATH still win; remove them.

## Install

By hand: use each project's releases or your package manager. With mise, copy this folder to `~/.config/mise/conf.d/cli/`, add `cli` to `env` in `~/.config/mise/miserc.local.toml`, then:

```sh
mise bootstrap --dry-run
mise bootstrap
```

## Check

```sh
mise exec -- gh --version
mise exec -- rg --version
mise exec -- nvim --version
```

Or `mise ls` to see every tool and its path.

## Remove

`mise uninstall <tool>`, or `mise bootstrap unapply cli --dry-run` while the folder is still in place. On Windows, `winget uninstall eza-community.eza`.
