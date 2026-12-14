{ config, pkgs, lib, ... }:

let
  dotfiles = "${config.home.homeDirectory}/developer/linux/dotfiles";
  link = path: config.lib.file.mkOutOfStoreSymlink "${dotfiles}/${path}";

  nvmSrc = pkgs.fetchFromGitHub {
    owner = "nvm-sh";
    repo = "nvm";
    rev = "v0.42.0";
    hash = "sha256-o6X7YsIlm82Mi29XMp3I48RrK2FhWXRO1qP/n7fiLx4=";
  };

  wl-kbptr = pkgs.wl-kbptr.overrideAttrs (old: {
    patches = (old.patches or [ ]) ++ [
      ../patches/wl-kbptr-null-xkb-guard.patch
      ../patches/wl-kbptr-double-click-0.4.0.patch
    ];
  });

  tgPatched = pkgs.tg.overridePythonAttrs (old: {
    patches = (old.patches or [ ]) ++ [
      ../patches/tg-auto-download-open.patch
    ];
  });

  ohMyZsh = pkgs.runCommand "oh-my-zsh-custom" { } ''
    mkdir -p $out
    cp -r ${pkgs.oh-my-zsh}/share/oh-my-zsh/. $out/
    chmod -R u+w $out
    rm -rf $out/custom
    mkdir -p $out/custom/plugins $out/custom/themes

    ln -s ${pkgs.zsh-autosuggestions}/share/zsh/plugins/zsh-autosuggestions \
      $out/custom/plugins/zsh-autosuggestions
    ln -s ${pkgs.zsh-history-substring-search}/share/zsh/plugins/zsh-history-substring-search \
      $out/custom/plugins/zsh-history-substring-search
    ln -s ${pkgs.zsh-fzf-tab}/share/fzf-tab \
      $out/custom/plugins/fzf-tab

    mkdir -p $out/custom/plugins/zsh-syntax-highlighting
    ln -s ${pkgs.zsh-syntax-highlighting}/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh \
      $out/custom/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.plugin.zsh

    mkdir -p $out/custom/plugins/zsh-completions
    ln -s ${pkgs.zsh-completions}/share/zsh/site-functions \
      $out/custom/plugins/zsh-completions/src

    ln -s ${pkgs.zsh-powerlevel10k}/share/zsh/themes/powerlevel10k \
      $out/custom/themes/powerlevel10k
  '';

  scriptFiles = builtins.readDir ../scripts;
in
{
  home.username = "miraziz";
  home.homeDirectory = "/home/miraziz";
  home.stateVersion = "25.11";

  home.packages = with pkgs; [
    gcc clang-tools gnumake cmake gdb nasm strace meson ninja patch
    nodejs go python3 pipx
    git gh lazygit neovim tmux

    fzf zoxide eza ripgrep fd bat btop jq unzip wget curl less plocate fastfetch file glow
    wl-clipboard cliphist

    foot wmenu mako
    swayidle swaylock wlopm xwayland
    river-classic rivercarro waybar fuzzel
    grim slurp swappy wf-recorder wayscriber ffmpeg
    brightnessctl pamixer playerctl pavucontrol
    wlr-randr libnotify wtype

    yazi imv zathura mpv telegram-desktop brave spotify
    postgresql pspg
    bluetui

    tree-sitter lua-language-server stylua shfmt
    bash-language-server marksman sqls prettierd
    shellcheck

    tgPatched nix-index
  ];

  home.file =
    (lib.mapAttrs'
      (name: _: lib.nameValuePair ".local/bin/${name}" { source = link "scripts/${name}"; })
      scriptFiles)
    // {
      ".zshrc".source = link "zsh/.zshrc";
      ".zshrc.local".source = link "zsh/.zshrc.local";
      ".p10k.zsh".source = link "zsh/.p10k.zsh";
      ".zprofile".source = link "zsh/.zprofile";
      ".gitconfig".source = link "git/.gitconfig";
      ".gitignore_global".source = link "git/.gitignore_global";
      ".tmux.conf".source = link "tmux/.tmux.conf";
      ".psqlrc".source = link "psql/.psqlrc";
      ".ideavimrc".source = link "ideavim/.ideavimrc";

      ".config/foot/foot.ini".source = link "foot/foot.ini";
      ".config/river/init".source = link "river/init";
      ".config/waybar/config".source = link "waybar/config";
      ".config/waybar/style.css".source = link "waybar/style.css";
      ".config/mako/config".source = link "mako/config";
      ".config/zathura/zathurarc".source = link "zathura/zathurarc";
      ".config/yazi/yazi.toml".source = link "yazi/yazi.toml";
      ".config/wl-kbptr/config".source = link "wl-kbptr/config";
      ".config/wayscriber/config.toml".source = link "wayscriber/config.toml";
      ".config/clangd/config.yaml".source = link "clangd/config.yaml";
      ".config/tridactyl/tridactylrc".source = link "tridactyl/tridactylrc";
      ".mailcap".source = link "mailcap";

      ".config/nvim/init.lua".source = link "nvim/init.lua";
      ".config/nvim/lazy-lock.json".source = link "nvim/lazy-lock.json";
      ".config/nvim/lua".source = link "nvim/lua";

      ".local/bin/cliphist".source = "${pkgs.cliphist}/bin/cliphist";
      ".local/bin/wl-kbptr".source = "${wl-kbptr}/bin/wl-kbptr";
      ".local/bin/tg".source = "${tgPatched}/bin/tg";

      ".oh-my-zsh".source = ohMyZsh;

      ".nvm/nvm.sh".source = "${nvmSrc}/nvm.sh";
      ".nvm/nvm-exec".source = "${nvmSrc}/nvm-exec";
      ".nvm/bash_completion".source = "${nvmSrc}/bash_completion";

      ".claude/skills/tg/SKILL.md".source = link "tg/skill/SKILL.md";
      ".agents/skills/tg/SKILL.md".source = link "tg/skill/SKILL.md";
      ".local/share/TelegramDesktop/tdata/shortcuts-custom.json".source =
        link "telegram/shortcuts-custom.json";
    };

  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
    NIXOS_OZONE_WL = "1";
    MOZ_ENABLE_WAYLAND = "1";
    ZSH_CACHE_DIR = "${config.home.homeDirectory}/.cache/oh-my-zsh";
  };

  home.activation.tgConfig = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    if [ ! -e "$HOME/.config/tg/conf.py" ]; then
      run mkdir -p "$HOME/.config/tg"
      run install -m 600 ${../tg/conf.py.template} "$HOME/.config/tg/conf.py"
    fi
    run chmod u+w "$HOME/.config/tg/conf.py"
  '';
}
