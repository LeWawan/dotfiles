# CLAUDE.md: dotfiles repo context

## Repo Overview

Cross-platform dotfiles for Arch Linux (Hyprland/Omarchy) and macOS, managed with GNU Stow. The `run` script is the main interactive installer (requires `gum`).

## Architecture

This repo is **public**. No employer names, internal repo names, credentials or personal data.

### Stow packages (each mirrors `$HOME`)
- `bash/` -> modular shell config + mise config
- `bin/` -> cross-platform scripts in `~/.local/bin/`
- `claude/` -> Claude Code skills. `~/.claude/CLAUDE.md`, `settings.json`, work skills and the opencode config stay local, never versioned here
- `tmux/` -> tmux config with tpm plugins
- `nvim/` -> neovim config (git submodule -> LeWawan/nvim, DO NOT edit inline)
- `macos/` -> macOS only: Alacritty, AeroSpace, Sketchybar
- `omarchy/` -> Linux only: Hyprland (Lua), Omarchy shell (`shell.json`), Alacritty, Btop, Fastfetch, Starship, MangoHud, gaming scripts
- `coolercontrol/` -> Arch only, **stowed to `/` not `$HOME`** with sudo. See `coolercontrol/README.md`

### Not packages
- `install/` -> setup scripts. `env.sh` defines the package list and `restow`, `_helpers.sh` the logging and package manager helpers
- `slicers/` -> 3D printing presets, linked by `install/link-slicers` (Linux and macOS paths)

## Key Conventions

- **The repo is the reference**: never run `stow --adopt` directly, it overwrites repo files silently. Use `install/stow`, and `dotfiles-drift --adopt` or `--restore` on a conflict.
- **`--no-folding`**: files are linked one by one so apps never write runtime state into the repo. After adding a file, run `install/stow` again. `nvim` is the exception.
- **One package = one thing you'd stow/unstow independently**. Don't split tools out of `omarchy/` or `macos/`.
- **XDG compliance**: configs go under `.config/` inside stow packages.
- **Shell is bash** (not zsh). Prompt is Starship. Dev tools come from the mise config.
- **Lint**: `shellcheck -x -S warning` on any script you touch.
- **Commit style**: conventional commits with scope, such as `feat(omarchy):`, `fix(bash):`, `chore(nvim):`, `refactor:`.

## Working with this repo

```bash
./run                    # interactive setup
install/stow             # link everything
install/stow -D          # unlink everything
dotfiles-drift --diff    # what no longer matches the repo
```

## Platform-specific notes

### Linux (Arch + Hyprland)
- Hyprland config is modular: `omarchy/.config/hypr/` has separate files for bindings, monitors, input, looknfeel, autostart.
- The base Hyprland/Omarchy defaults are sourced first, then user overrides are applied.
- `omarchy/.config/omarchy/hooks/post-update.d/dotfiles-drift.hook` runs after each Omarchy update and notifies when a versioned file was replaced or edited.
- Custom scripts in `omarchy/.local/bin/`: gaming launchers (omarchy-gaming-install, omarchy-gaming-launch, omarchy-gaming-launch-opentrack), x11-clipboard-sync, brightness toggle, opentrack-launcher (Python), vpns (WireGuard management).

### macOS
- AeroSpace for tiling WM, Sketchybar for status bar.
- Alacritty uses `/opt/homebrew/bin/bash` as shell.
- Sketchybar has its own items/ and plugins/ directories with shell scripts.

## Do NOT

- Edit files inside `nvim/.config/nvim/` from this repo (it's a submodule).
- Use zsh syntax in bash configs.
- Hardcode paths that differ between macOS and Linux without platform checks.
- Add secrets, credentials, or `.env` files.
- Run `stow coolercontrol` without `-t /` and `sudo` (see `coolercontrol/README.md`).
