# Keyboard-Only River Workstation — Cheat Sheet

> `$mod` = `Super/Win`, `CapsLock` = `Esc`. The River bindings below follow [river/init](river/init).

---

## 1. River Window & Tag Management

| Key | Action |
| :--- | :--- |
| `$mod+Return` | Open Foot terminal |
| `$mod+d` | App launcher (`fuzzel`) |
| `$mod+q` | Close focused window |
| `$mod+h / l` | Focus view left / right |
| `$mod+j / k` | Focus next / previous view |
| `$mod+Shift+h / j / k / l` | Swap window left / next / previous / right |
| `$mod+1..9`, `$mod+0` | Focus tag 1..9 / all tags |
| `$mod+Shift+1..9`, `$mod+Shift+0` | Move window to tag 1..9 / all tags |
| `$mod+Ctrl+1..9` | Toggle tag 1..9 visibility |
| `$mod+Shift+Ctrl+1..9` | Toggle tag 1..9 on the focused window |
| `$mod+Tab` | Back to the previously focused tags |
| `$mod+w` | `rivercarro` layout: cycle main-left / monocle |
| `$mod+f` | Fullscreen |
| `$mod+space` | Toggle floating |
| `$mod` + left / right / middle mouse button | Move / resize / toggle floating |
| `$mod+Shift+r` | Reload River config (`~/.config/river/init`) |
| `$mod+Shift+e` | Exit River |

Without `rivercarro` the config falls back to `rivertile`, and `$mod+w` toggles fullscreen.

---

## 2. Pointer Emulation (`wl-kbptr`)

| Key | Action |
| :--- | :--- |
| `$mod+g` | `wl-kbptr` (`tile` -> `bisect`, patched build) |
| `$mod+Shift+t` | Toggle touchpad (`enabled` / `disabled`) |

The touchpad is off by default: `touchpad-toggle-river watch` (started from `river/init`) enables it only while a Telegram Desktop window is focused.

### Inside `wl-kbptr` (`bisect` mode):
- `a / s / d / f` and `j / k / l / ;`: Narrow down sub-area
- `Backspace`: Step back one selection
- `Enter` or `Space`: Move cursor to red marker without clicking
- `g`: Left click | `x`: Double left click | `h`: Right click | `b`: Middle click | `Esc`: Cancel

---

## 3. Clipboard, Notifications, Screenshots, System Controls

| Key | Action |
| :--- | :--- |
| `$mod+v` | Clipboard history picker (`cliphist` + `fuzzel`) |
| `$mod+n` | Dismiss all notifications (`makoctl dismiss --all`) |
| `Print` | Screenshot full screen -> clipboard |
| `$mod+Shift+s` | Screenshot selected region (`slurp`) -> clipboard |
| `$mod+Shift+x` | Lock screen (`swaylock`) |
| `XF86AudioMute/Raise/Lower` | Volume mute / +5% / -5% |
| `XF86AudioPlay/Next/Prev` | Media playback (`playerctl`) |
| `XF86MonBrightnessUp/Down` | Brightness +5% / -5% |

---

## 4. Firefox + Tridactyl

### Tridactyl (`~/.config/tridactyl/tridactylrc`, requires `:nativeinstall` in Firefox):
- `f` / `F`: Follow link in current / new tab (home-row hints `asdfghjkl`)
- `j / k / gg / G / Ctrl+d / Ctrl+u`: Smooth scroll
- `J / K`: Next / Previous tab (custom binding)
- `H / L`: Back / Forward in history (Tridactyl default)
- `d / u`: Close tab / Undo close tab (Tridactyl default)
- `o / t`: Open URL in current / new tab

### Firefox Built-in Shortcuts (Official Mozilla Docs):
- `Ctrl+L`: Focus address bar | `Ctrl+K` / `Ctrl+E`: Search bar
- `Ctrl+T` / `Ctrl+W` / `Ctrl+Shift+T`: New / Close / Reopen tab
- `Ctrl+Tab` / `Ctrl+Shift+Tab`: Next / Previous tab | `Ctrl+1..8`, `Ctrl+9`: Jump tab
- `/`: Quick Find text | `'`: Quick Find **links only** (Enter to open)
- `F7`: Toggle **Caret Browsing** (text cursor on webpage)
- `%` in address bar: Search open tabs (Firefox Awesomebar built-in)

---

## 5. Yazi File Manager & Shell (`y` / `yazi`)

- Launch with `y` in Zsh so quitting (`q`) `cd`s into the last directory (`Q` quits without `cd`).
- `h / j / k / l`, `gg / G`: Navigate directories & files
- `Space`: Select/deselect | `v`: Visual select
- `y` / `x` / `p`: Yank (copy) / Cut / Paste
- `d` / `D`: Trash / Permanent delete | `r`: Rename | `a`: Create file/dir (end with `/`)
- `s`: Search filenames via `fd` | `S`: Search contents via `rg` | `Ctrl+s`: Cancel search
- `z`: Jump via `zoxide` | `/`: Filter current directory
- `Enter`: Open with configured opener (`nvim` for text, `zathura` for PDF, `imv` for images)
- **GTK File Dialog (Open/Save):** `Ctrl+L` to type path directly, `Tab`/`Shift+Tab` between panes, `Up/Down` + `Enter`, `Esc` to cancel.

---

## 6. Zathura (PDF) & `imv` (Images)

### Zathura (`man 1 zathura`):
- `j / k / h / l` or `Space / Shift+Space`: Scroll
- `J / K`: Next / Previous page | `gg / G / <n>G`: First / Last / Nth page
- `a` / `s`: Best-fit / Fit-width | `+ / -`: Zoom
- `/` / `?` + `n / N`: Search text | `f`: Follow PDF link
- `Ctrl+r`: Toggle dark recolor | `q`: Quit

### `imv` (`man 1 imv`):
- `Left / Right`: Previous / Next image | `gg / G`: First / Last image
- `h / j / k / l`: Pan | `i / o` or `+ / -`: Zoom | `c`: Center
- `Ctrl+r`: Rotate 90° | `f`: Fullscreen | `s`: Scaling mode | `q`: Quit

---

## 7. Telegram Desktop (Official `shortcuts-default.json` + Custom Vim-style `shortcuts-custom.json`)

- **Custom Vim-style shortcuts** (active after restarting Telegram):
  - `Alt+j` / `Alt+k`: Next / Previous chat
  - `Ctrl+Alt+j` / `Ctrl+Alt+k`: Next / Previous folder
  - `Alt+g` / `Alt+Shift+g`: First / Last chat
  - `Alt+i` (or `Ctrl+\`): Open chat menu/info | `Alt+p`: Chat preview | `Alt+r`: Mark read | `Alt+a`: Archive | `Alt+s`: Scheduled
- **Built-in:**
  - `Ctrl+0`: Saved Messages | `Ctrl+1`: All Chats | `Ctrl+2..7`: Folders 1..6 | `Ctrl+8`: Last Folder | `Ctrl+9`: Archive
  - `Ctrl+F`: Search chat | `Ctrl+J`: Contacts | `Up` (empty box): Edit last sent message | `Esc`: Back / Clear
- **Mouse-less actions inside a chat** (`Reply`, `Forward`, `React`, `Copy`, `Attach`):
  - `$mod+g` (`wl-kbptr`) -> point at message -> `h` (right-click) -> `Up/Down` + `Enter` in context menu
- **To‘liq Vim alternativasi — terminal `tg` (Foot/tmux):** to‘liq qo‘llanma [tg/README.md](tg/README.md). Asosiy tugmalar:
  - Chatlar: `j/k`, `J/K`, `g`, `l`/`Enter` ochish, `u` read/unread, `m` mute, `p` pin, `/` qidirish, `ng`/`ns` yangi guruh/secret, `dd` o‘chirish/chiqish.
  - Xabarlar: `j/k`, `J/K`, `G`, `Space`/`Ctrl+Space` belgilash, `y` yank, `p` forward, `r`/`R` reply, `i`/`a` yozish, `I`/`A` `nvim`da uzun xabar, `e` tahrirlash, `dd` o‘chirish.
  - Yuborish: `S` fayl picker, `sd`/`sp`/`sv`/`sa`/`sn`, `Ctrl+V` yoki `sc` clipboard rasm *(patch)*, `v` ovozli xabar.
  - Boshqa: `D` yuklab olish, `O` saqlash, `l` ochish, `o` URL, `u`/`c` info, `z` chat list, `[`/`]` chat almashtirish, `?` yordam, `q` chiqish.

---

## 8. Postman (Official Docs + `wl-kbptr`)

- `Ctrl+Enter`: Send request | `Ctrl+S`: Save | `Ctrl+L`: Focus URL bar
- `Ctrl+T` / `Ctrl+W` / `Ctrl+D`: New / Close / Duplicate tab
- `Ctrl+Tab` / `Ctrl+1..9`: Switch tabs
- `Ctrl+K`: Universal search | `Ctrl+Shift+P`: Command Palette
- `Ctrl+,`: Settings | `Ctrl+/`: Shortcuts overlay
- **Requires `$mod+g` (`wl-kbptr`)**: Body format radio/dropdown (`raw`/`JSON`), Params/Headers/Auth sub-tabs when focus is trapped, Environment selector dropdown, Response copy/format buttons.

---

## 9. Terminal: Foot + Zsh Vi Mode + Tmux

### Foot (No Mouse Scroll & Copy):
- `Ctrl+Shift+s`: Open **currently visible screen** (great inside `agy` / `claude` TUI!) in floating `nvim -R`
- `Ctrl+Shift+e`: Open **entire scrollback** in floating `nvim -R` (`/` search, `v`/`yy` copy to clipboard, `q` close)
- `Ctrl+Shift+g`: Open **last command output** in floating `nvim -R` (uses Zsh OSC-133)
- `Ctrl+Shift+y`: Hint-copy visible URLs (`Ctrl+Shift+o` opens them)
- `Ctrl+Mod1+y`: Hint-copy visible hex hashes (git commits, etc.)
- `Ctrl+Shift+z` / `Ctrl+Shift+x`: Jump to previous / next prompt
- `Ctrl+Shift+k` / `Ctrl+Shift+j`: Scroll up / down 1 line (`Alt+Shift+u` / `Alt+Shift+d` half-page)
- `Ctrl+Shift+r`: Search scrollback | `Ctrl+Shift+c` / `Ctrl+Shift+v`: Copy / Paste

### Zsh (Vi Mode):
- `Esc` (`CapsLock`): Vi Normal mode (`h/j/k/l`, `w/b`, `ciw`, `dd`, `0/$`)
- `Esc` -> `v`: Edit current command line in **Neovim**
- `Ctrl+a` / `Ctrl+e` (in Insert mode), `Ctrl+Space` (accept autosuggestion), `Ctrl+r` / `Ctrl+t` / `Alt+c` (`fzf`)

### Tmux (`Ctrl+a` prefix, auto-starts in Foot):
- `Alt+v` (no prefix!) or `Ctrl+a [`: Enter **Vi Copy Mode** (`hjkl`, `Ctrl+u/d`, `/`, `v` select, `y` copy via `wl-copy`)
- `Ctrl+a e`: Open pane scrollback in floating `nvim -R` popup
- `Ctrl+a c` / `Ctrl+a |` / `Ctrl+a -`: New window / Split horizontal / Split vertical in current directory
- `Alt+hjkl`: Switch panes | `Ctrl+a H/J/K/L`: Resize panes

### Neovim `:terminal` (`Space+t`):
- `Alt+Esc` (or `Ctrl+\ Ctrl+n`): Switch to Normal mode (plain `Esc` passes through to `claude`/`yazi`/`lazygit`)
