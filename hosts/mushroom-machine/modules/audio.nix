{
  inputs,
  pkgs,
  ...
}: let
  alsa-ucm-conf-cros = inputs.alsa-ucm-conf-cros.packages.${pkgs.stdenv.hostPlatform.system}.default;
in {
  environment = {
    systemPackages = [
      pkgs.sof-firmware
      inputs.alsa-ucm-conf-cros.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
    sessionVariables.ALSA_CONFIG_UCM2 = "${alsa-ucm-conf-cros}/share/alsa/ucm2";
  };
  boot.extraModprobeConfig = ''
    options snd-intel-dspcfg dsp_driver=3
  '';
  services.pulseaudio.enable = false;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    wireplumber = {
      extraConfig = {
        "51-increase-headroom" = {
          "monitor.alsa.rules" = [
            {
              matches = [
                {
                  "node.name" = "alsa_output.*";
                }
              ];
              actions.update-props."api.alsa.headroom" = "2048";
            }
          ];
        };
        "51-disable-pro-audio" = {
          "monitor.alsa.rules" = [
            {
              matches = [
                {
                  "api.alsa.card.name" = "~(sof|avs|acp).*";
                }
              ];
              actions.update-props."api.acp.disable-pro-audio" = true;
            }
          ];
        };
      };
    };
  };
}
