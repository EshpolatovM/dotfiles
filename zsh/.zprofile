export ZSH_CACHE_DIR="${XDG_CACHE_HOME:-$HOME/.cache}/oh-my-zsh"

# Auto-start River on tty1
if [ -z "${WAYLAND_DISPLAY}" ] && [ "${XDG_VTNR:-0}" -eq 1 ]; then
  export XDG_SESSION_TYPE=wayland
  export XDG_CURRENT_DESKTOP=river
  export XDG_SESSION_DESKTOP=river
  export MOZ_ENABLE_WAYLAND=1
  export NIXOS_OZONE_WL=1
  exec river
fi


# Added by Antigravity CLI installer
export PATH="/home/miraziz/.local/bin:$PATH"
