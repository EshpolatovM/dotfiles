# 🐧 Dotfiles — 100% Keyboard-Only NixOS + River Workstation

NixOS + River (Wayland) uchun to‘liq klaviaturadan boshqariladigan, minimal va tezkor ish stoli konfiguratsiyalari.

---

## 🚀 Asosiy tarkib

* **NixOS ([nix/](nix/)):** flake + Home Manager. [configuration.nix](nix/configuration.nix) — tizim (River, PipeWire, NVIDIA, shriftlar), [home.nix](nix/home.nix) — paketlar va barcha konfiglarni shu repo’dagi fayllarga symlink qilish (`mkOutOfStoreSymlink`).
* **River WM ([river/init](river/init)) & Waybar ([waybar/](waybar/)):** `rivercarro` layout (`$mod+w` — main-left / monocle), touchpad toggle (`$mod+Shift+t`; Telegram Desktop fokusda bo‘lganda avtomatik yoqiladi), `wl-kbptr` (`tile` -> `bisect`), `mako` bildirishnomalar, `cliphist` + `fuzzel` (`$mod+v`), clipboard’ga screenshot (`Print`, `$mod+Shift+s`). To‘liq ro‘yxat: [KEYBINDINGS.md](KEYBINDINGS.md).
* **Terminal ([foot/foot.ini](foot/foot.ini), [tmux/.tmux.conf](tmux/.tmux.conf), [zsh/.zshrc](zsh/.zshrc)):** Foot avtomatik `tmux` bilan ochiladi (`Alt+v` — Vim Copy Mode, `Ctrl+a e` — scrollback `nvim -R` popup), Zsh Vi rejimi (`bindkey -v`, `Esc -> v` Neovim’da tahrirlash, `OSC-133`), hamda `Ctrl+Shift+s/e/g` (`pipe-visible`/`pipe-scrollback`/`pipe-command-output`).
* **Neovim ([nvim/](nvim/)):** Neovim 0.12+ minimal sozlama (built-in `vim.lsp.completion` + `gc` commenting, pure-Lua statusline, `gitsigns.nvim`, `nvim-lint`, `conform.nvim`, `telescope.nvim`, `oil.nvim`, saqlangan C/clangd/GDB workflow).
* **Brauzer & Hujjatlar & Telegram:** Firefox + [Tridactyl](tridactyl/tridactylrc), [Zathura](zathura/zathurarc) (PDF), `imv` (rasmlar), [Yazi](yazi/yazi.toml), Telegram Desktop ([telegram/shortcuts-custom.json](telegram/shortcuts-custom.json)) va terminal `tg` — to‘liq qo‘llanma [tg/README.md](tg/README.md), Linux/Wayland config [tg/conf.py.template](tg/conf.py.template), clipboard-rasm patch [patches/tg-clipboard-image.patch](patches/tg-clipboard-image.patch), media’ni ochishdan oldin yuklab oladigan patch [patches/tg-auto-download-open.patch](patches/tg-auto-download-open.patch) (NixOS’da `home.nix` orqali qo‘llanadi), agent skill [tg/skill/SKILL.md](tg/skill/SKILL.md).

---

## 🛠️ O‘rnatish (NixOS)

```bash
git clone git@github.com:EshpolatovM/dotfiles.git ~/developer/linux/dotfiles
cd ~/developer/linux/dotfiles
# Yangi mashinada: shu mashinaning hardware konfiguratsiyasini yozing
sudo nixos-generate-config --show-hardware-config > nix/hardware-configuration.nix
sudo nixos-rebuild switch --flake ./nix#nixos
```

Flake tizimni ([nix/configuration.nix](nix/configuration.nix)) va Home Manager’ni ([nix/home.nix](nix/home.nix)) birga quradi: paketlar o‘rnatiladi, `wl-kbptr` va `tg` patch’lar bilan yig‘iladi, konfiglar esa shu repo’dagi fayllarga symlink qilinadi. Shuning uchun konfigni tahrirlagandan keyin qayta build shart emas. Repo aynan `~/developer/linux/dotfiles` da turishi kerak (`home.nix` shu yo‘lni ishlatadi), foydalanuvchi nomi — `miraziz`.

Keyingi yangilashlar: `update` (alias: `sudo nixos-rebuild switch --flake ~/developer/linux/dotfiles/nix#nixos`).

### NixOS’siz distroda

`./install.sh` konfiglarni symlink qiladi (paketlarni o‘zingiz o‘rnatasiz). `bootstrap-fedora.sh` Fedora + Sway davridan qolgan: u River’ni o‘rnatmaydi.

---

## ⚠️ Qo‘lda bajariladigan qadamlar (yangi mashinada 1 marta)

1. **Terminal Telegram (`tg`) login:** `tg login` (shaxsiy telefon raqam `PHONE` maxfiylik uchun Git’ga qo‘shilmagan; `~/.config/tg/conf.py` birinchi build’da [tg/conf.py.template](tg/conf.py.template) dan yaratiladi). To‘liq qo‘llanma: **[tg/README.md](tg/README.md)**. Agent skill (`~/.claude/skills/tg`, `~/.agents/skills/tg`) Home Manager orqali ulanadi.
2. **Firefox Tridactyl:** `addons.mozilla.org` dan **Tridactyl** o‘rnating, keyin Firefox ichida `:nativeinstall` (bergan buyruqni terminalda ishga tushiring) va `:source` bajaring.
3. **Telegram Desktop:** `Ctrl+Q` bilan qayta oching (`shortcuts-custom.json` yuklanishi uchun).
4. **River / Shell yangilash:** `Super + Shift + r` va `exec zsh`.

---

To‘liq klaviatura tugmalari ro‘yxati: **[KEYBINDINGS.md](KEYBINDINGS.md)**.
