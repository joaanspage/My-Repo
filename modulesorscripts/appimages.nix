{ pkgs, ... }:

let
  # Common libraries most Electron / Flutter / GTK AppImages expect
  defaultExtraPkgs = pkgs: with pkgs; [
    gtk3
    glib
    json-glib
    libsecret
    libepoxy
    webkitgtk_4_1
    libayatana-appindicator
    xdg-user-dirs
    nss
    nspr
    alsa-lib
    libxkbcommon
    mesa
  ];

  # Reusable wrapper function
  wrapAppImage = {
    pname,
    version ? "latest",
    src,
    extraPkgs ? (_: []),
  }:
    let
      contents = pkgs.appimageTools.extractType2 { inherit pname version src; };
    in
    pkgs.appimageTools.wrapType2 {
      inherit pname version src;
      extraPkgs = p: (defaultExtraPkgs p) ++ (extraPkgs p);
      extraInstallCommands = ''
        install -m 444 -D ${contents}/*.desktop -t $out/share/applications 2>/dev/null || true
        cp -r ${contents}/usr/share/icons $out/share/ 2>/dev/null || true
      '';
    };

  # ==========================================================
  # ADD YOUR APPIMAGES BELOW
  # ==========================================================
  myAppImages = [
    # Example 1: Local file (requires --impure when rebuilding)
    # (wrapAppImage {
    #   pname = "my-app";
    #   src = /home/catniko/appimages/MyApp.AppImage;
    # })

    # Example 2: Pure fetchurl (works without --impure)
    # (wrapAppImage {
    #   pname = "other-app";
    #   version = "1.2.3";
    #   src = pkgs.fetchurl {
    #     url = "https://example.com";
    #     sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
    #   };
    # })
    # just remove the tag here and place something idk
  ];
in
{
  environment.systemPackages = myAppImages;
}

