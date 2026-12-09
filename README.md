# 🐧 Dotfiles — 100% Keyboard-Only Sway Workstation

Fedora Linux + Sway (Wayland) uchun to‘liq klaviaturadan boshqariladigan, minimal va tezkor ish stoli konfiguratsiyalari.

---

## 🚀 Asosiy tarkib

* **Sway WM ([sway/config](sway/config)):** Touchpad o‘chirilgan (`$mod+Shift+t` favqulodda yoqish), `wl-kbptr` (patch qilingan build) + `mode "mouse"` (`$mod+Mod1+g`), `mako` bildirishnomalar, `cliphist` + `wofi`, sichqonchasiz screenshotlar, `nmtui` / `bluetoothctl` / `audio-control` TUI oynalari, yengil `swaybar-status`, va to‘liq shpargalka (`$mod+F1` -> [KEYBINDINGS.md](KEYBINDINGS.md)).
* **Terminal ([foot/foot.ini](foot/foot.ini), [tmux/.tmux.conf](tmux/.tmux.conf), [zsh/.zshrc](zsh/.zshrc)):** Foot avtomatik `tmux` bilan ochiladi (`Alt+v` — Vim Copy Mode, `Ctrl+a e` — scrollback `nvim -R` popup), Zsh Vi rejimi (`bindkey -v`, `Esc -> v` Neovim’da tahrirlash, `OSC-133`), hamda `Ctrl+Shift+s/e/g` (`pipe-visible`/`pipe-scrollback`/`pipe-command-output`).
* **Neovim ([nvim/](nvim/)):** Neovim 0.12+ minimal sozlama (built-in `vim.lsp.completion` + `gc` commenting, pure-Lua statusline, `gitsigns.nvim`, `nvim-lint`, `conform.nvim`, `telescope.nvim`, `oil.nvim`, saqlangan C/clangd/GDB workflow).
* **Brauzer & Hujjatlar & Telegram:** Firefox + [Tridactyl](tridactyl/tridactylrc), [Zathura](zathura/zathurarc) (PDF), `imv` (rasmlar), [Yazi](yazi/yazi.toml), Telegram Desktop ([telegram/shortcuts-custom.json](telegram/shortcuts-custom.json)) va terminal `tg` — to‘liq qo‘llanma [tg/README.md](tg/README.md), Linux/Wayland config [tg/conf.py.template](tg/conf.py.template), clipboard-rasm patch [patches/tg-clipboard-image.patch](patches/tg-clipboard-image.patch), agent skill [tg/skill/SKILL.md](tg/skill/SKILL.md).

---

## 🛠️ Yangi noutbuk yoki toza Fedora o‘rnatishda tiklash

### 1-usul — To‘liq avtomatik tiklash (yangi Fedora uchun):
```bash
git clone git@github.com:EshpolatovM/dotfiles.git ~/developer/linux/dotfiles
cd ~/developer/linux/dotfiles
chmod +x bootstrap-fedora.sh install.sh
./bootstrap-fedora.sh
```
Bu skript Fedora paketlarini o‘rnatadi, `wl-kbptr` ni `patches/wl-kbptr-null-xkb-guard.patch` bilan yig‘ib `~/.local/bin/wl-kbptr` ga qo‘yadi, `tg` va `prettier` ni o‘rnatadi, `./install.sh` orqali barcha symlinklarni va `~/.config/tg/conf.py` ni yaratadi, XDG standart ilovalarni belgilaydi hamda Neovim plagin/LSP/Treesitter’larni sinxronlaydi.

### 2-usul — Faqat konfiguratsiyalarni ulash (paketlar bor bo‘lsa):
```bash
./install.sh
```

---

## ⚠️ Git’ga kiritilmaydigan / qo‘lda bajariladigan qadamlar (yangi mashinada 1 marta)

1. **Zsh’ni asosiy shell qilish:** `chsh -s $(which zsh)`
2. **`yazi` o‘rnatish** *(Fedora 44 rasmiy repolarida yo‘q)*: `cargo install --locked yazi-fm yazi-cli` yoki rasmiy GitHub release binar faylini `~/.local/bin/` ga qo‘yish.
3. **Terminal Telegram (`tg`) login:** `tg login` (shaxsiy telefon raqam `PHONE` maxfiylik uchun Git’ga qo‘shilmagan; `tg/conf.py.template` esa avtomatik Linux sozlamalarini yaratadi). To‘liq qo‘llanma: **[tg/README.md](tg/README.md)**. Agent skill (`~/.claude/skills/tg`, `~/.agents/skills/tg`) `install.sh` orqali avtomatik o‘rnatiladi.
4. **Firefox Tridactyl:** `addons.mozilla.org` dan **Tridactyl** o‘rnating, keyin Firefox ichida `:nativeinstall` (bergan buyruqni terminalda ishga tushiring) va `:source` bajaring.
5. **Telegram Desktop:** `Ctrl+Q` bilan qayta oching (`shortcuts-custom.json` yuklanishi uchun).
6. **Sway / Shell yangilash:** `Super + Shift + c` (yoki `swaymsg reload`) va `exec zsh`.

---

To‘liq klaviatura tugmalari ro‘yxati: **[KEYBINDINGS.md](KEYBINDINGS.md)** (`Super + F1`).
