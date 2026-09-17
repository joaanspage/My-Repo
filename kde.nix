{ config, pkgs, ... }:

{
  services.xserver.enable = true;

  services.xserver.windowManager.i3 = {
    enable = true;
    extraPackages = with pkgs; [
      i3status
      i3lock
      dmenu
    ];
  };

  services.desktopManager.plasma6.enable = true;

  services.displayManager.defaultSession = "plasmax11";

  services.xserver.displayManager.session = [
    {
      manage = "desktop";
      name = "plasmax11";
      start = ''
        exec env KDEWM=${pkgs.i3}/bin/i3 /run/current-system/sw/bin/startplasma-x11
      '';
    }
  ];
}
