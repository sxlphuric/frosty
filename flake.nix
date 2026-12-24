{
  description = "My NixOS Flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nvchad-config = {
      url = "github:sxlphuric/nvchad-config";
      flake = false;
    };
    nix4nvchad = {
      url = "github:nix-community/nix4nvchad";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.nvchad-starter.follows = "nvchad-config";
    };
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };
    helium = {
      url = "github:AlvaroParker/helium-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    agenix.url = "github:ryantm/agenix";
    obsidian-extensions = {
      url = "github:karaolidis/nix-obsidian-extensions";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    flatpak.url = "github:in-a-dil-emma/declarative-flatpak/latest";
    hjem = {
      url = "github:feel-co/hjem";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    niri-scratchpad-flake = {
      url = "github:gvolpe/niri-scratchpad";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    plymouth-theme-chromeos = {
      url = "path:packages/plymouth-theme-chromeos/";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    sung = {
      url = "path:packages/sung/";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    limusic = {
      url = "path:packages/limusic";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    ytm-rs = {
      url = "path:packages/ytm-rs";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    yapfast = {
      url = "path:packages/yapfast";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    flow-desktop = {
      url = "path:packages/flow-desktop";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    serein = {
      url = "path:packages/serein";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    donacord = {
      url = "path:packages/donacord";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    alsa-ucm-conf-cros = {
      url = "path:packages/alsa-ucm-conf-cros";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {
    self,
    nixpkgs,
    home-manager,
    nix4nvchad,
    agenix,
    obsidian-extensions,
    flatpak,
    alsa-ucm-conf-cros,
    hjem,
    niri-scratchpad-flake,
    plymouth-theme-chromeos,
    sung,
    ...
  } @ inputs: {
    nixosConfigurations = let
      # change this to attr set (name) if we get more attributes
      update_outofspace = false;
      mkNixosConfig = name:
        nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          specialArgs = {
            inherit inputs;
            inherit name;
            inherit update_outofspace;
          };
          modules = [
            ./generation-config.nix

            ./hosts/${name}/hardware-configuration.nix
            ./hosts/${name}/modules/audio.nix
            ./hosts/${name}/modules/networking.nix
            ./hosts/${name}/modules/boot.nix
            ./hosts/${name}/modules/hardware.nix
            ./hosts/${name}/extra-config.nix
            ./hosts/${name}/extra-packages.nix

            # common
            ./modules/firewall.nix
            ./modules/users.nix
            ./modules/userland.nix
            ./modules/sudo.nix
            ./modules/services.nix
            ./modules/programs.nix
            ./modules/boot.nix

            ./hjem.nix

            agenix.nixosModules.default
            flatpak.nixosModules.default
            home-manager.nixosModules.home-manager
            hjem.nixosModules.default
            {
            }
          ];
        };
    in {
      nixfx = mkNixosConfig "nixfx";
      mushroom-machine = mkNixosConfig "mushroom-machine";
    };
  };
}
