# languages

Language runtimes and their package managers, installed by mise `[tools]`.

| Tool | Spec | Notes |
|---|---|---|
| uv | latest | Python packages, projects and Python versions |
| bun | latest | |
| node | 24 | Active LTS line. Includes npm and npx |
| pnpm | latest | Registry backend `aqua:pnpm/pnpm` |
| rust | stable | mise core backend, drives rustup |
| go | 1 | |
| cmake, ninja | latest | Build tools |

Platforms: linux-x64, linux-arm64, windows-x64 (the lock resolved all three). No sudo or UAC needed.

## Prerequisites

Rust links through a C compiler. Install the [`cc`](../cc/) component on Linux, or Visual Studio Build Tools on Windows, before building Rust code.

## Versions

The specs are ranges. fleet's `loadout` pins exact versions with global lock files made by `mise lock --global`, and installs with `mise install --locked`. Without a lock file, `24` means the newest 24.x.

## Rust and existing installs

mise's `rust` installs rustup if it is missing. It reuses an existing `~/.rustup` and `~/.cargo`, so an install you already have is not replaced, and `cargo install` still writes to `~/.cargo/bin`. A first install downloads about 1.5 GB into `~/.rustup` on arm64 Linux. To keep mise's toolchains apart, set `rust.rustup_home` and `rust.cargo_home` in mise settings.

## Coming from nvm

1. Import the versions you have: `mise sync node --nvm`.
2. Remove the nvm lines from your shell startup files (`~/.bashrc`, `~/.profile`), or at least put them after `mise activate`. Two managers on one PATH fight.
3. Open a new shell and check `which node` points into `~/.local/share/mise`.
4. `.nvmrc` files are ignored until you run `mise settings add idiomatic_version_file_enable_tools node`.
5. `npm i -g` packages live in the active Node and disappear when the version changes. Install CLIs as their own tools with the `npm:` backend instead.

## uv and Python

This component installs `uv` but not `python`. uv downloads and manages its own Pythons, projects and virtual environments. Add mise's `python` tool only if you want one global default Python. Both use python-build-standalone, so to share installs run `mise sync python --uv`.

## Install

By hand: use each tool's own installer. With mise, copy this folder to `~/.config/mise/conf.d/languages/`, add `languages` to `env` in `~/.config/mise/miserc.local.toml`, then:

```sh
mise bootstrap --dry-run
mise bootstrap
```

## Check

```sh
mise exec -- node --version
mise exec -- uv --version
mise exec -- cargo --version
mise exec -- go version
```

## Remove

Run `mise bootstrap unapply languages --dry-run` while the folder is still in place, or `mise uninstall <tool>` per tool. `~/.rustup` and `~/.cargo` stay and need removing by hand.

## Stable paths (Linux)

A hook links `~/.local/bin/uv`, `uvx` and `~/.bun/bin/bun`, `bunx` to mise's copies through its `latest` install link, which every upgrade moves. These are the paths uv's and bun's own installers use, so services, cron jobs and plugins that start them by absolute path keep working after the standalone installs are removed. A regular file at one of these paths is left alone with a warning; remove the standalone install first.
