{ config, pkgs, inputs, lib, ... }:

{
  imports =
    [ # Those are my pkgs:
      ./pkgs.nix
      #hyprland file
    #  ./hyprland.nix
      #kde file
    #  ./kde.nix
      #this is my hardware config
      ./hardware-configuration.nix
      #this is my niri conf
      ./niri.nix   
      #windowManager(dwm)
      ./dwm.nix
];

services.logind = {
  lidSwitch = "ignore";
  lidSwitchExternalPower = "ignore";
  lidSwitchDocked = "ignore";
};

programs.gamemode.enable = true;

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
 ];

#this is for wifi
  networking.networkmanager.wifi.powersave = false;
  hardware.enableAllFirmware = true;

# some bs for osu stable

  environment.systemPackages = [
    inputs.nix-gaming.packages.${pkgs.stdenv.hostPlatform.system}.osu-stable
  ];

nix.settings = {
  substituters = [ "https://nix-gaming.cachix.org" ];
  trusted-public-keys = [ "nix-gaming.cachix.org-1:nbjlureqMbRAxR1gJ/f3hxemL9svXaZF/Ees8vCUUs4=" ];
};

 programs.fish.enable = true;

 users.users.catniko.shell = pkgs.fish;

 services.upower.enable = true;

 services.power-profiles-daemon.enable = true;

fonts.packages = with pkgs; [
  nerd-fonts.jetbrains-mono
];

environment.variables.GSETTINGS_SCHEMA_DIR =
  "${pkgs.gsettings-desktop-schemas}/share/gsettings-schemas/${pkgs.gsettings-desktop-schemas.name}/glib-2.0/schemas";

  programs.steam = {
  enable = true;
};

  swapDevices = [
  {
    device = "/swapfile";
    size = 8192;
  }
];

  services.flatpak.enable = true;

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "solstice"; # Define your hostname.

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Europe/Bucharest";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "ro_RO.UTF-8";
    LC_IDENTIFICATION = "ro_RO.UTF-8";
    LC_MEASUREMENT = "ro_RO.UTF-8";
    LC_MONETARY = "ro_RO.UTF-8";
    LC_NAME = "ro_RO.UTF-8";
    LC_NUMERIC = "ro_RO.UTF-8";
    LC_PAPER = "ro_RO.UTF-8";
    LC_TELEPHONE = "ro_RO.UTF-8";
    LC_TIME = "ro_RO.UTF-8";
  };

 # X11 & NVIDIA DRIVER CONFIGURATION
  services.xserver.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.graphics.enable = true;

  hardware.nvidia = {
    modesetting.enable = true;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
    open = false; # Forces proprietary drivers

    # Intel + Nvidia Hybrid Setup
    prime = {
      sync.enable = true;
      intelBusId = "PCI:0:2:0"; 
      nvidiaBusId = "PCI:1:0:0";
    };
  };

  # WINDOW MANAGER (i3) SETUP
#  services.xserver.windowManager.i3 = {
#    enable = true;
#    extraPackages = with pkgs; [
#      i3status
#      i3lock
#      dmenu
#    ];
#  };

# DESKTOP ENVIRONMENT (KDE PLASMA 6) & SDDM LOGIN
services.displayManager = {
  sddm.enable = false;
  ly.enable = true;

  ly.x11Support = true;
};
services.xserver.verbose = 7;
#  services.desktopManager.plasma6.enable = true;
#  services.displayManager.defaultSession = "plasmax11"; 

 # CUSTOM PLASMA + i3 HYBRID SESSION ARRAYS
 #   services.xserver.displayManager.session = [
 #   {
 #     manage = "desktop";
 #     name = "plasmax11"; 
 #     start = ''
 #       exec env KDEWM=${pkgs.i3}/bin/i3 /run/current-system/sw/bin/startplasma-x11
 #     '';
 #   }
 # ];
 
 # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Audio
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    lowLatency.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # Use the WirePlumber session manager
    #wireplumber.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."catniko" = {
    isNormalUser = true;
    description = "CatNiko";
    extraGroups = [ "networkmanager" "wheel" ];
  };
  #more bluetooth shenanigans to play oneshot
  services.udev.extraRules = "KERNEL==\"hidraw*\", ATTRS{idVendor}==\"045E\", ATTRS{idProduct}==\"*\", MODE=\"0660\", TAG+=\"uaccess\"";
  hardware.xpadneo.enable = true;

  # Install firefox.
  programs.firefox.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  system.stateVersion = "26.05"; # Did you read the comment? 
  # No I didnt, sorry Nix
}
