{
  description = "Nix Flake for Flow Desktop Appimage";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs?ref=nixos-unstable";
  };

  outputs = inputs: {
    packages =
      builtins.mapAttrs (system: pkgs: {
        flow-desktop = pkgs.callPackage ./default.nix {};

        default = inputs.self.packages.${system}.flow-desktop;
      })
      inputs.nixpkgs.legacyPackages;
  };
}
