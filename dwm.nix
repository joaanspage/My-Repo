
{ config, pkgs, inputs, lib, ... }:

{
  services.xserver.windowManager.dwm.enable = true;

  environment.systemPackages = with pkgs; [
    # Suckless
    dmenu
    st

    # Compositor
    picom

    # Wallpaper
    feh

    # Notifications
    dunst
    libnotify

    # Clipboard
    xclip
    xsel

    # System tray
    networkmanagerapplet

    # Audio
    pavucontrol

    # Authentication
    polkit_gnome

    # Display utilities
    xorg.xrandr
    xorg.xsetroot

    # File manager
    pcmanfm
  ];

  # Authentication agent
  systemd.user.services.polkit-gnome-authentication-agent-1 = {
    description = "Polkit GNOME Authentication Agent";
    wantedBy = [ "graphical-session.target" ];
    serviceConfig = {
      ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
      Restart = "on-failure";
    };
  };
}

