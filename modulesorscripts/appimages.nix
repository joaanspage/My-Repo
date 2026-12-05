{ pkgs, ... }:

let
  wrapAppImage = { pname, version ? "5.2.7", src, extraPkgs ? (_: []) }:
    let
      contents = pkgs.appimageTools.extractType2 { inherit pname version src; };
    in
    pkgs.appimageTools.wrapType2 {
      inherit pname version src extraPkgs;
      extraInstallCommands = ''
        install -m 444 -D ${contents}/*.desktop -t $out/share/applications 2>/dev/null || true
        cp -r ${contents}/usr/share/icons $out/share/ 2>/dev/null || true
      '';
    };

  spotiflac = wrapAppImage {
    pname = "spotiflac";
    src = /home/catniko/appimages/SpotiFLAC-v5.2.7-linux-x86_64.AppImage;
    extraPkgs = pkgs: with pkgs; [
     json-glib
      libsecret
      gtk3
      glib
      webkitgtk_4_1
      libepoxy
      libayatana-appindicator
      xdg-user-dirs
   ];
  };
in
{
  environment.systemPackages = [
    spotiflac
  ];
}

