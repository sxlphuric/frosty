{
  imports = [
    ./tailscale.nix
    ./flatpak.nix
    ./printing.nix
    ./niri-polkit.nix
    ./nohang.nix
    ./crossmacro.nix
  ];
  # List services that you want to enable:
  #
  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;
}
