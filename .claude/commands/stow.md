Link or unlink the dotfiles packages.

Usage: /stow or /stow -D

Arguments: $ARGUMENTS

Steps:
1. Run `install/stow` from the repo root, or `install/stow -D` to unlink. Never call `stow --adopt` directly.
2. On a conflict, show `dotfiles-drift --diff` and ask whether to run `dotfiles-drift --adopt` (keep live) or `dotfiles-drift --restore` (keep repo).
3. `coolercontrol` targets `/` and needs sudo. If sudo asks for a password, give the user the command to run.
4. On Linux, run `hyprctl reload` afterwards.
