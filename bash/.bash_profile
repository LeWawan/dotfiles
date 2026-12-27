# --- ~/.bash_profile ---

[[ -f ~/.bashrc ]] && . ~/.bashrc

. "$HOME/.local/share/../bin/env"

# Mammouth Code
export PATH="$HOME/.mammouth/bin:$PATH"

# Cuda (/etc/profile.d/cuda.sh already adds it to PATH)
if [[ -d /opt/cuda ]]; then
  export CUDA_HOME=/opt/cuda
  export NVCC=/opt/cuda/bin/nvcc
fi
