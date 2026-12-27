# shellcheck shell=bash
# Sourced by install/stow, install/link-slicers and dotfiles-drift.

DOTFILES="${DOTFILES:-$HOME/.dotfiles}"

# Packages stowed to $HOME. coolercontrol targets / and is handled in install/stow.
STOW_PACKAGES=(bin nvim bash tmux claude)
if [[ "$(uname -s)" == "Darwin" ]]; then
  STOW_PACKAGES+=(macos)
else
  STOW_PACKAGES+=(omarchy)
fi

restow() {
  # One conflicting package must not keep the others from being linked.
  local pkg flags rc=0
  for pkg in "$@"; do
    # Link file by file, so apps never write their runtime state into the repo.
    # nvim is a submodule and stays a single directory link.
    flags=(--no-folding)
    [[ "$pkg" == nvim ]] && flags=()
    stow -d "$DOTFILES" -t "$HOME" ${flags[@]+"${flags[@]}"} -R "$pkg" || rc=1
  done
  return "$rc"
}
