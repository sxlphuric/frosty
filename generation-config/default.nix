{name, ...}: {
  imports = [
    ./home-manager.nix
    ./nixpkgs.nix
    ./options.nix
    ./nix.nix
  ];

  system.stateVersion = "26.05";
  nix.settings.experimental-features = ["nix-command" "flakes"];
  networking.hostName = "${name}";
}
