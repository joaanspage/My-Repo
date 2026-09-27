{ pkgs, ... }:

{
  # Required to allow proprietary software like Discord to install
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
   (discord.override {
     withVencord = true;
     })

    # --- System Tools & Utilities ---
    curl
    git
    wget
    neovim
    vim
    htop
    nixfmt
    fastfetch
    btop
    kdePackages.dolphin
    glib
    swayimg
    easyeffects
    rnnoise-plugin
    bibata-cursors
    unimatrix
    cava
    lavat
    figlet
    tty-clock
    obs-studio
    hyprshot
    slurp
    grim
    gsettings-desktop-schemas
    whatsie
    zoom-us
    prismlauncher
    unzip  
    xwayland-satellite
    foot  
    vscode
    luaPackages.tree-sitter-cli
    vlc
    fd
    fzf
    ripgrep    
    clang
    clang-tools
    tree-sitter
    obsidian
    librewolf 
     # C / C++
  gcc
  gnumake
  cmake

  # Python
  python3

  # Rust
  rustc
  cargo

  # Lua
  lua

  # JavaScript / TypeScript
  nodejs


 # --- Daily Applications ---
   
    discord
    audacious
    audacious-plugins  # Adds Winamp skin support and extra audio effects
    osu-lazer-bin
    etterna

    # --- Extras for i3 session ---

    kitty
    feh                

  ];
}
