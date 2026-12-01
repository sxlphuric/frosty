{
  description = "Nix Flake for Alsa-ucm-conf-cros";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs?ref=nixos-unstable";
  };

  outputs = inputs: {
    packages =
      builtins.mapAttrs (system: pkgs: {
        alsa-ucm-conf-cros = pkgs.callPackage ./default.nix {};

        default = inputs.self.packages.${system}.alsa-ucm-conf-cros;
      })
      inputs.nixpkgs.legacyPackages;
  };
}
