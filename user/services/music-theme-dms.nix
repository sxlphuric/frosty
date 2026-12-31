{
  lib,
  pkgs,
  ...
}: {
  systemd.user.services.music-theme-dms = {
    Unit = {
      Description = "dux shell and wallpaper themer based on music album art";
      PartOf = ["graphical-session.target"];
      After = ["graphical-session.target" "dms.service"];
      Requires = ["dms.service"];
    };
    Service = {
      Environment = "PATH=${lib.makeBinPath (with pkgs; [
        imagemagick
        jq
        bash
        coreutils
        curl
        playerctl
        dux-shell
        matugen
      ])}";
      ExecStart = ["/home/mushroom/nixos-config/user/scripts/music-theme-dms.sh"];
    };
    Install.WantedBy = ["graphical-session.target"];
  };
}
