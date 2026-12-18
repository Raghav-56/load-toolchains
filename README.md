# load-toolchains

Toolchain components for [mise](https://mise.jdx.dev): language runtimes, a C/C++ toolchain and everyday command-line tools. Each component is a folder with one `mise.<name>.toml` and a README. Tested with mise 2026.12.10.

| Component | What it sets up | Mechanism | Needs sudo or UAC |
|---|---|---|---|
| [`languages`](languages/) | uv, bun, node (24) with npm, pnpm, rust, go, cmake, ninja | `[tools]` | no |
| [`cc`](cc/) | build-essential, clang, pkg-config (Linux); LLVM (Windows) | `[bootstrap.packages]` | yes |
| [`cli`](cli/) | gh, ripgrep, fd, fzf, zoxide, eza, neovim, jq | `[tools]`, plus winget for eza on Windows | Windows only, for eza |
| [`upgrades`](upgrades/) | Daily mise tool upgrades | systemd user timer or Windows Scheduled Task | no |

Platforms: linux-x64, linux-arm64 and windows-x64. Windows arm64 and macOS are not covered.

## Use one component alone

```sh
mkdir -p ~/.config/mise/conf.d
cp -r cli ~/.config/mise/conf.d/cli
echo 'env = ["cli"]' >> ~/.config/mise/miserc.local.toml   # or list several: env = ["cli", "languages"]
mise bootstrap --dry-run
mise bootstrap
```

mise reads module folders in `conf.d/` one level deep, and the `env` entry in `miserc.local.toml` selects the module by name. If the file already has an `env` line, add the name to it instead of appending a second line.

## Versions

The files ask for ranges (`"24"`, `"latest"`). To pin exact versions, make a lock file with `mise lock --global` in a clean home and install with `mise install --locked`. See [mise lock files](https://mise.jdx.dev/dev-tools/mise-lock.html#global-lockfiles). mise holds back releases younger than 24 hours unless a version is pinned exactly.

## Checks

`.github/workflows/check.yml` parses every TOML file, runs `mise bootstrap --dry-run` for each component on ubuntu-latest and windows-latest, and does a real `mise install` of `languages` and `cli` on ubuntu-latest.

## Licence

[MIT](LICENSE)
