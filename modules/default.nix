{
  imports = [
    ./firewall.nix
    ./users.nix
    ./userland.nix
    ./hardware.nix
    ./sudo.nix
    ./services
    ./programs.nix
    ./boot.nix
  ];
}
