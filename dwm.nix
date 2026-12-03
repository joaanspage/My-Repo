
{ config, pkgs, inputs, lib, ... }:

{
  services.xserver.windowManager.dwm = {
    enable = true;

    package = pkgs.dwm.overrideAttrs (oldAttrs: {
      postPatch = (oldAttrs.postPatch or "") + ''
        cp ${./dwm/config.h} config.h
      '';
    });

    extraSessionCommands = ''
      ${pkgs.xorg.xrandr}/bin/xrandr \
        --output HDMI-0 \
        --mode 1920x1080 \
        --rate 144 \
        --primary \
        --output eDP-1-1 --off
    '';
  };

  environment.systemPackages = with pkgs; [
    # Applications
    foot
    dmenu
    pcmanfm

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

