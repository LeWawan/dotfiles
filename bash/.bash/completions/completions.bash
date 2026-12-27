# Available on macos at : /opt/homebrew/share/bash-completion/completions/
if [[ -s $HOMEBREW_PREFIX/etc/profile.d/bash_completion.sh ]]; then
  source "$HOMEBREW_PREFIX/etc/profile.d/bash_completion.sh"
fi

# Available on linux at : /usr/share/bash-completion/completions/
if [[ ! -v BASH_COMPLETION_VERSINFO && -f /usr/share/bash-completion/bash_completion ]]; then
  source /usr/share/bash-completion/bash_completion
fi

source "${HOME}/.bash/completions/pnpm-completions.bash"
