{ pkgs, inputs, config, ... }:

{
  nixpkgs.config.allowUnfree = true;

  programs.niri = {
    enable = true;
  };

  environment.systemPackages = with pkgs; [
    cliphist
    wl-clipboard
    inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
    rofi
  ];
}
