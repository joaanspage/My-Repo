{ pkgs, ... }:

let
  # Helper function so you can easily add more AppImages later
  wrapAppImage = { pname, version ? "1.0.0", src }:
    let
      contents = pkgs.appimageTools.extractType2 { inherit pname version src; };
    in
    pkgs.appimageTools.wrapType2 {
      inherit pname version src;
      extraInstallCommands = ''
        install -m 444 -D ${contents}/*.desktop -t $out/share/applications 2>/dev/null || true
        cp -r ${contents}/usr/share/icons $out/share/ 2>/dev/null || true
      '';
    };

  spotiflac = wrapAppImage {
    pname = "spotiflac";
    src = /home/YOUR_USER/AppImages/SpotiFLAC.AppImage;
  };
in
{
  environment.systemPackages = [
    spotiflac
  ];
}

