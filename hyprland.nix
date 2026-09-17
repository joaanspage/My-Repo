{ inputs, pkgs, ... }:

{
  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
  };

  environment.systemPackages = with pkgs; [
    inputs.hyprmod.packages.${pkgs.stdenv.hostPlatform.system}.default
    hyprlock
    hypridle
    hyprpaper
    waybar
    rofi
    wl-clipboard
  ];
}
