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
      niri-scratchpad
      gnome-solanum
      gnome-calendar
      tty-clock
      # xmind
      imv
      wl-mirror
      kdePackages.keysmith
      donacord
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
          helium
          supertuxkart
          prismlauncher
        ]
    );
}
