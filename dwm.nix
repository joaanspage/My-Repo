{ config, pkgs, inputs, lib, ... }:

let
  dmenuXYW = pkgs.dmenu.overrideAttrs (oldAttrs: {
    patches = (oldAttrs.patches or []) ++ [
      ./dwm/patches/dmenu-xyw-5.2.diff
    ];
  });
in
{
  services.picom = {
    enable = true;
    backend = "glx";
    vSync = true;

    fade = true;
    fadeDelta = 5;
    fadeSteps = [ 0.04 0.04 ];
    fadeExclude = [
      "class_g = 'dmenu'"
    ];
  };

  environment.sessionVariables = {
    XCURSOR_THEME = "Bibata-Modern-Classic";
    XCURSOR_SIZE = "20";
  };

  services.xserver.windowManager.dwm = {
    enable = true;

    package = pkgs.dwm.overrideAttrs (oldAttrs: {
      postPatch = (oldAttrs.postPatch or "") + ''
        patch -p1 < ${./dwm/patches/logo.diff}

        substituteInPlace dwm.c \
          --replace-fail 'bh = drw->fonts->h + 2;' \
                         'bh = drw->fonts->h + 4;' \
          --replace-fail 'NetWMWindowTypeDialog, NetClientList, NetLast };' \
                         'NetWMWindowTypeDialog, NetClientList, NetWMWindowOpacity, NetLast };' \
          --replace-fail 'static void setmfact(const Arg *arg);' \
                         'static void setmfact(const Arg *arg); static void setopacity(Client *c, double opacity);' \
          --replace-fail 'netatom[NetClientList] = XInternAtom(dpy, "_NET_CLIENT_LIST", False);' \
                         'netatom[NetClientList] = XInternAtom(dpy, "_NET_CLIENT_LIST", False); netatom[NetWMWindowOpacity] = XInternAtom(dpy, "_NET_WM_WINDOW_OPACITY", False);' \
          --replace-fail 'if (!getrootptr(&x, &y))' \
                         'setopacity(c, 0.85); if (!getrootptr(&x, &y))' \
          --replace-fail 'XUngrabPointer(dpy, CurrentTime);' \
                         'setopacity(c, 1.0); XUngrabPointer(dpy, CurrentTime);' \
          --replace-fail 'int x, w, tw = 0;' \
                         'int x, w, tw = 0, cw; char *clock = NULL;' \
          --replace-fail 'tw = TEXTW(stext) - lrpad + 2;' \
                         'clock = strstr(stext, "||"); if (clock) { *clock = 0; clock += 2; } tw = TEXTW(stext) - lrpad + 2;' \
          --replace-fail 'drw_text(drw, m->ww - tw, 0, tw, bh, 0, stext, 0);' \
                         'drw_text(drw, m->ww - tw, 0, tw, bh, 0, stext, 0); if (clock) *(clock - 2) = 124;' \
          --replace-fail 'm->sel->name' '""' \
          --replace-fail 'drw_setscheme(drw, scheme[m->tagset[m->seltags] & 1 << i ? SchemeSel : SchemeNorm]);' \
                         'drw_setscheme(drw, scheme[SchemeNorm]);' \
          --replace-fail 'drw_map(drw, m->barwin, 0, 0, m->ww, bh);' \
                         'if (clock) {
            cw = TEXTW(clock);
            drw_setscheme(drw, scheme[SchemeNorm]);
            drw_text(drw, (m->ww - cw) / 2, 0, cw, bh, 0, clock, 0);
          }
          drw_map(drw, m->barwin, 0, 0, m->ww, bh);'

        cat << 'EOF' >> dwm.c
        void
        setopacity(Client *c, double opacity)
        {
          if (opacity >= 0 && opacity < 1) {
            unsigned long real_opacity = (unsigned long)(opacity * 0xffffffff);
            XChangeProperty(dpy, c->win, netatom[NetWMWindowOpacity], XA_CARDINAL,
                            32, PropModeReplace, (unsigned char *)&real_opacity, 1);
          } else {
            XDeleteProperty(dpy, c->win, netatom[NetWMWindowOpacity]);
          }
        }
        EOF

        cp ${./dwm/config.h} config.h
      '';
    });

    extraSessionCommands = ''
      ${pkgs.feh}/bin/feh --bg-fill "/home/catniko/Pictures/Normal Photos/wallhaven-p9jx2e_1920x1080.png"

      ${pkgs.xrandr}/bin/xrandr \
        --output HDMI-0 \
        --mode 1920x1080 \
        --rate 144 \
        --primary \
        --output eDP-1-1 --off

      ${pkgs.xrdb}/bin/xrdb -merge /home/catniko/.Xresources
    '';
  };

  environment.systemPackages = with pkgs; [
    st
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
