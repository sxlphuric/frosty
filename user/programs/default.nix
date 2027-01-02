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

    ./starship.nix
    ./shells.nix
    ./kitty.nix
    ./zed-editor.nix
    ./zen-browser.nix
    ./git.nix
    ./cava.nix
    ./fastfetch.nix
    ./obsidian.nix
    ./nvchad.nix
    ./sober.nix
    ./niri.nix
    ./eza.nix
    ./nheko.nix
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
      inputs.donacord.packages.${pkgs.stdenv.hostPlatform.system}.default
      limusic
      ytm-rs
      yapfast
      flow-desktop
      serein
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
