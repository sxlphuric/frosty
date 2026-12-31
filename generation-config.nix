{name, ...}: {
  imports = [
    ./generation-config/home-manager.nix
    ./generation-config/nixpkgs.nix
    ./generation-config/options.nix
    ./generation-config/nix.nix
  ];

  system.stateVersion = "26.05";
  nix.settings.experimental-features = ["nix-command" "flakes"];
  networking.hostName = "${name}";
}
