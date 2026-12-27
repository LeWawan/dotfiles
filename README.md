# dotfiles

Arch Linux (Omarchy/Hyprland) and macOS dotfiles, managed with [GNU Stow](https://www.gnu.org/software/stow/).

```bash
git clone --recursive git@github.com:LeWawan/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
./run
```

`./run` is an interactive installer. It needs [gum](https://github.com/charmbracelet/gum).

## Packages

Each package mirrors `$HOME`.

| Package | Description | Platforms |
|---------|-------------|-----------|
| `bash` | Shell config, aliases, completions, [mise](https://mise.jdx.dev/) config | all |
| `bin` | Personal scripts | all |
| `claude` | Claude Code skills | all |
| `nvim` | Neovim ([submodule](https://github.com/LeWawan/nvim)) | all |
| `tmux` | Tmux + tpm plugins | all |
| `omarchy` | Hyprland, Omarchy shell, Alacritty, Btop, Starship, gaming scripts | Linux |
| `macos` | AeroSpace, Sketchybar, Alacritty | macOS |
| `coolercontrol` | Fan profiles, stowed to `/` (see [README](coolercontrol/README.md)) | Arch |

Two directories are not packages:

- `install/` holds the setup scripts called by `./run`.
- `slicers/` holds OrcaSlicer and BambuStudio presets, linked by `install/link-slicers` on both platforms.

## Keeping configs in sync

The repo is the reference and nothing gets overwritten silently. `install/stow` stops on a conflict. On Omarchy, a `post-update` hook sends a notification when an update replaced or edited a versioned file.

```bash
dotfiles-drift             # list files that no longer match the repo
dotfiles-drift --diff      # show the differences
dotfiles-drift --adopt     # keep the live versions, then review with git diff
dotfiles-drift --restore   # go back to the repo versions, live ones kept as .bak
```

## Dev tools

`mise install` installs what `bash/.config/mise/config.toml` lists. Add one with `mise use -g <tool>`.

Lint scripts with `shellcheck -x -S warning run install/* bin/.local/bin/*`.
