{ config, pkgs, inputs, lib, ... }:

let
  dmenuXYW = pkgs.dmenu.overrideAttrs (oldAttrs: {
    patches = (oldAttrs.patches or []) ++ [
      ./dwm/patches/dmenu-xyw-5.2.diff
    ];
  });

  stCustom = pkgs.st.overrideAttrs (oldAttrs: {
    postPatch = (oldAttrs.postPatch or "") + ''
      cp ${./st/config.h} config.h
    '';
  });
in
{
  services.picom = {
    enable = true;
    backend = "glx";
  };

  environment.sessionVariables = {
    XCURSOR_THEME = "Bibata-Modern-Classic";
    XCURSOR_SIZE = "20";
  };

  services.xserver.windowManager.dwm = {
    enable = true;

    package = pkgs.dwm.overrideAttrs (oldAttrs: {
      postPatch = (oldAttrs.postPatch or "") + ''
        patch -p1 < ${./dwm/patches/barpadding-6.6.diff}
        patch -p1 < ${./dwm/patches/logo.diff}

        substituteInPlace dwm.c \
          --replace-fail 'bh = drw->fonts->h + 2;' 'bh = drw->fonts->h + 6;'

        cp ${./dwm/config.h} config.h
      '';
    });

    extraSessionCommands = ''
      ${pkgs.feh}/bin/feh --bg-fill "/home/catniko/Pictures/Normal Photos/wallhaven-yqmy3k_1920x1080.png"

      ${pkgs.xorg.xrandr}/bin/xrandr \
        --output HDMI-0 \
        --mode 1920x1080 \
        --rate 144 \
        --primary \
        --output eDP-1-1 --off

      ${pkgs.xorg.xrdb}/bin/xrdb -merge /home/catniko/.Xresources
    '';
  };

  environment.systemPackages = with pkgs; [
    stCustom
    kitty
    dmenuXYW
    pcmanfm
    feh
    dunst
    libnotify
    xclip
    xsel
    networkmanagerapplet
    pavucontrol
    polkit_gnome
    xrandr
    xsetroot
    xrdb
  ];

  systemd.user.services.polkit-gnome-authentication-agent-1 = {
    description = "Polkit GNOME Authentication Agent";
    wantedBy = [ "graphical-session.target" ];

    serviceConfig = {
      ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
      Restart = "on-failure";
    };
  };
}
