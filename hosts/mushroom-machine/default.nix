{
  imports = [
    ./hardware-configuration.nix
    ./modules/audio.nix
    ./modules/networking.nix
    ./modules/boot.nix
    ./modules/hardware.nix
    ./extra-config.nix
    ./extra-packages.nix
  ];
}
