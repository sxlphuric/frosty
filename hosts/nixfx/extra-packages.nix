{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    kdiskmark
    ticktick
    nmap
  ];
}
