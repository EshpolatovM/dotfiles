#!/usr/bin/env bash
# ==============================================================================
# Full Keyboard-Only Sway Workstation Bootstrap for Fresh Fedora Linux
# Installs Fedora packages, builds patched wl-kbptr, installs tg/LSPs,
# links dotfiles, sets XDG defaults, and syncs Neovim plugins/tools.
# ==============================================================================

set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "[1/6] Installing Fedora packages..."
sudo dnf install -y \
  sway swaylock swayidle swaybg foot zsh tmux neovim \
  wl-clipboard cliphist grim slurp swappy wofi wmenu mako jq wtype \
  fd-find ripgrep fzf bat eza zoxide plocate \
  zathura zathura-pdf-mupdf imv \
  brightnessctl playerctl NetworkManager-tui bluez pipewire wireplumber \
  nodejs npm nodejs-bash-language-server shfmt ShellCheck \
  python3-pip pipx git gcc gdb meson ninja-build cmake patch \
  wayland-devel wayland-protocols-devel libxkbcommon-devel cairo-devel

mkdir -p "$HOME/.local/bin"
if [ -x /usr/bin/cliphist ] && [ ! -e "$HOME/.local/bin/cliphist" ]; then
  ln -sfn /usr/bin/cliphist "$HOME/.local/bin/cliphist"
fi

echo "[2/6] Building patched wl-kbptr (with xkb_state NULL guard + --drag)..."
BUILD_DIR="$(mktemp -d)"
trap 'rm -rf "$BUILD_DIR"' EXIT
git clone --depth 1 https://github.com/moverest/wl-kbptr.git "$BUILD_DIR/wl-kbptr"
git -C "$BUILD_DIR/wl-kbptr" apply "$DOTFILES_DIR/patches/wl-kbptr-null-xkb-guard.patch"
git -C "$BUILD_DIR/wl-kbptr" apply "$DOTFILES_DIR/patches/wl-kbptr-double-click.patch"
meson setup "$BUILD_DIR/wl-kbptr/build" "$BUILD_DIR/wl-kbptr" --buildtype=release
meson compile -C "$BUILD_DIR/wl-kbptr/build"
install -m 755 "$BUILD_DIR/wl-kbptr/build/wl-kbptr" "$HOME/.local/bin/wl-kbptr"

echo "[3/6] Installing CLI tools (tg via pipx, prettier via npm)..."
if command -v pipx >/dev/null 2>&1; then
  pipx install tg || pipx upgrade tg || true
  TG_PY="$HOME/.local/share/pipx/venvs/tg/bin/python"
  if [ -x "$TG_PY" ]; then
    TG_SITE="$("$TG_PY" -c 'import os, tg; print(os.path.dirname(os.path.dirname(tg.__file__)))')"
    if [ -f "$TG_SITE/tg/controllers.py" ] && ! grep -q "send_clipboard_image" "$TG_SITE/tg/controllers.py"; then
      patch -d "$TG_SITE" -p1 < "$DOTFILES_DIR/patches/tg-clipboard-image.patch"
    fi
  fi
fi
if command -v npm >/dev/null 2>&1 && ! command -v prettier >/dev/null 2>&1; then
  mkdir -p "$HOME/.npm-global"
  npm config set prefix "$HOME/.npm-global"
  npm install -g prettier
fi

echo "[4/6] Linking all dotfiles and configs..."
"$DOTFILES_DIR/install.sh"

echo "[5/6] Setting XDG default applications (Firefox, Zathura, imv)..."
if command -v xdg-settings >/dev/null 2>&1 && [ -f /usr/share/applications/org.mozilla.firefox.desktop ]; then
  xdg-settings set default-web-browser org.mozilla.firefox.desktop || true
fi
if command -v xdg-mime >/dev/null 2>&1; then
  [ -f /usr/share/applications/org.mozilla.firefox.desktop ] && \
    xdg-mime default org.mozilla.firefox.desktop x-scheme-handler/http x-scheme-handler/https text/html || true
  [ -f /usr/share/applications/org.pwmt.zathura.desktop ] && \
    xdg-mime default org.pwmt.zathura.desktop application/pdf || true
  [ -f /usr/share/applications/imv.desktop ] && \
    xdg-mime default imv.desktop image/png image/jpeg image/webp image/gif || true
fi

echo "[6/6] Syncing Neovim plugins, Mason LSPs/formatters, and Treesitter parsers..."
nvim --headless "+Lazy! sync" +qa || true
nvim --headless -c "MasonInstall clang-format lua-language-server stylua marksman eslint_d sqls" +qa || true
nvim --headless -c 'lua local ok, ts = pcall(require, "nvim-treesitter"); if ok and ts.install then ts.install({"sql", "yaml"}):wait(60000) end' +qa || true

echo ""
echo "=== Bootstrap complete! Manual steps remaining on a fresh machine ==="
echo "1. Set Zsh as default shell: chsh -s \$(which zsh)"
echo "2. Install yazi (not in Fedora 44 repos): cargo install --locked yazi-fm yazi-cli (or download release binary to ~/.local/bin/)"
echo "3. Login to terminal Telegram: tg login"
echo "4. Firefox: install Tridactyl add-on from addons.mozilla.org, then run :nativeinstall and :source"
echo "5. Restart Telegram Desktop (Ctrl+Q) if running so shortcuts-custom.json loads"
