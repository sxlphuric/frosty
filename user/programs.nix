{
  pkgs,
  inputs,
  config,
  update_outofspace,
  ...
}: {
  imports = [
    inputs.nix4nvchad.homeManagerModules.default
    inputs.zen-browser.homeModules.twilight
    inputs.agenix.homeManagerModules.default

    ./programs/starship.nix
    ./programs/shells.nix
    ./programs/kitty.nix
    ./programs/zed-editor.nix
    ./programs/zen-browser.nix
    ./programs/git.nix
    ./programs/cava.nix
    ./programs/fastfetch.nix
    ./programs/obsidian.nix
    ./programs/nvchad.nix
    ./programs/sober.nix
    ./programs/niri.nix
    ./programs/eza.nix
    ./programs/nheko.nix
  ];
  home.packages = with pkgs;
    [
      nerd-fonts.jetbrains-mono
      maple-mono.NF-unhinted

      kew

      tela-circle-icon-theme
      bibata-cursors
      utterly-round-plasma-style
      darkly
      kdePackages.qt6ct
      inputs.niri-scratchpad-flake.packages.${pkgs.stdenv.hostPlatform.system}.default
      gnome-solanum
      gnome-calendar
      tty-clock
      # xmind
      imv
      wl-mirror
      kdePackages.keysmith
      inputs.limusic.packages.${pkgs.stdenv.hostPlatform.system}.default
      inputs.ytm-rs.packages.${pkgs.stdenv.hostPlatform.system}.default
      inputs.yapfast.packages.${pkgs.stdenv.hostPlatform.system}.default
      inputs.flow-desktop.packages.${pkgs.stdenv.hostPlatform.system}.default
      inputs.serein.packages.${pkgs.stdenv.hostPlatform.system}.default
      inputs.donacord.packages.${pkgs.stdenv.hostPlatform.system}.default
      niri-sidebar
      concord-tui
    ]
    ++ (
      if update_outofspace
      then []
      else
        with pkgs; [
          krita
          arduino-ide
          inputs.helium.packages.${pkgs.stdenv.hostPlatform.system}.default
          supertuxkart
          prismlauncher
        ]
    );
}
