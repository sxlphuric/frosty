{
  config,
  pkgs,
  lib,
  inputs,
  update_outofspace,
  ...
}: let
  sddm-astronaut-themed =
    (pkgs.sddm-astronaut.override {
      embeddedTheme = "pixel_sakura";
      themeConfig = {
        Font = "unscii";
        # HeaderTextColor = "#d5c4a1";
        # Background = "Backgrounds/your-custom-background.png";
      };
    }).overrideAttrs (oldAttrs: {
      installPhase =
        oldAttrs.installPhase
        + ''
          chmod u+w $out/share/sddm/themes/sddm-astronaut-theme/Backgrounds/
          cp ${pkgs.kdePackages.plasma-workspace-wallpapers}/share/wallpapers/ScarletTree/contents/images_dark/5120x2880.png \
            $out/share/sddm/themes/sddm-astronaut-theme/Backgrounds/your-custom-background.png
        '';
    });
  primary = config.networking.hostName == "nixfx";
in {
  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # Programs (these are installed and CONFIGURED by nix and given bindings so you can configure them straight in the config.nix)
  programs.vim.enable = true;

  programs.niri.enable = true;
  services.displayManager.defaultSession = "niri";
  programs.dux-shell = {
    enable = config.programs.niri.enable;
    systemd.target = "niri.service";
  };
  # programs.dux-files.enable = true;
  programs.dux-search.enable = true;
  programs.dux-calendar.enable = true;

  programs.fish.enable = true;
  programs.zsh.enable = true;

  programs.gamemode.enable = true;
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
  };
  programs.localsend = {
    enable = true;
    openFirewall = true;
  };

  programs.gpu-screen-recorder.enable = true;
  programs.nix-ld.enable = true;

  programs.nh = {
    enable = true;
    clean.enable = true;
    clean.extraArgs = "--keep-since 4d --keep 3";
    flake = "/home/mushroom/nixos-config";
  };

  services.playerctld.enable = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget

  # Packages (these are just installed, no preconfiguration
  #
  #

  virtualisation.waydroid = {
    enable = true;
    package = pkgs.waydroid-nftables;
  };

  systemd = {
    packages = [pkgs.waydroid-helper];
    services.waydroid-mount.wantedBy = ["multi-user.target"];
  };

  environment.systemPackages = with pkgs;
    [
      zellij
      waydroid-helper
      wl-clipboard
      kitty
      git
      mpv
      most
      awatcher
      aw-server-rust
      kdePackages.filelight
      kdePackages.kclock
      gpu-screen-recorder-gtk
      kdePackages.kdeconnect-kde
      kdePackages.kamoso
      qalculate-qt
      inputs.agenix.packages."${stdenv.hostPlatform.system}".default
      rubik
      inter
      kdePackages.qtmultimedia
      unscii
      nunito
      libqalculate
      dix
      inputs.sung.packages."${stdenv.hostPlatform.system}".default
      playerctl
      atkinson-hyperlegible
      atkinson-hyperlegible-next
    ]
    ++ [sddm-astronaut-themed]
    ++ (
      if primary
      then with pkgs; [ticktick nmap]
      else []
    )
    ++ (
      if update_outofspace
      then []
      else with pkgs; [libreoffice-qt]
    );

  fonts.packages = [
    pkgs.unscii
    pkgs.nunito
    pkgs.atkinson-hyperlegible
    pkgs.atkinson-hyperlegible-next
  ];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };
}
