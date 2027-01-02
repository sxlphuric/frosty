{
  imports = [
    ./firewall.nix
    ./users.nix
    ./userland.nix
    ./sudo.nix
    ./services
    ./programs.nix
    ./boot.nix
  ];
}
