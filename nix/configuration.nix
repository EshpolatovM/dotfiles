{ pkgs, lib, ... }: {
  imports = [ ./hardware-configuration.nix ];

  nixpkgs.config.allowUnfree = true;

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  swapDevices = [ { device = "/var/lib/swapfile"; size = 8 * 1024; } ];

  networking.hostName = "nixos";
  networking.networkmanager.enable = true;
  time.timeZone = "Asia/Tashkent";

  hardware.graphics.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
    modesetting.enable = true;
    open = true;
    nvidiaSettings = false;
  };

  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    wireplumber.enable = true;
  };

  services.libinput.enable = true;
  hardware.bluetooth.enable = true;
  services.locate.enable = true;

  programs.river-classic.enable = true;

  xdg.portal = {
    enable = true;
    wlr.enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    config.common.default = [ "wlr" "gtk" ];
  };

  programs.zsh.enable = true;
  programs.firefox.enable = true;
  programs.command-not-found.enable = true;

  systemd.tmpfiles.rules = [
    "L+ /usr/bin/gh - - - - ${pkgs.gh}/bin/gh"
    "L+ /usr/share/foot/themes/catppuccin-mocha - - - - ${./foot-themes/catppuccin-mocha.ini}"
  ];

  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    stdenv.cc.cc
    zlib
    openssl
    curl
    libgcc
    glibc
  ];

  fonts.packages = with pkgs; [
    jetbrains-mono
    nerd-fonts.jetbrains-mono
    noto-fonts
    noto-fonts-color-emoji
  ];

  users.users.miraziz = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "video" "render" "audio" "input" ];
    shell = pkgs.zsh;
  };

  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    MOZ_ENABLE_WAYLAND = "1";
    WLR_NO_HARDWARE_CURSORS = "1";
    ZSH_CACHE_DIR = "/home/miraziz/.cache/oh-my-zsh";
  };

  environment.pathsToLink = [ "/share/zsh" ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  system.stateVersion = "25.11";
}
