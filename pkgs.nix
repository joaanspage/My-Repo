 { pkgs, config, lib, ... }:
{
  # Required to allow proprietary software like Discord to install
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    # --- System Tools & Utilities ---
    curl
    git
    wget
    neovim
    htop
    nixfmt
    fastfetch
    btop
    glib
    swayimg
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
    ghostty
    yazi
    alacritty
    kitty
    lutris
    unrar
    unimatrix
    cowsay
    motrix
    lazygit
    nerd-fonts.iosevka
    flameshot
    hyfetch
    supertuxkart
    spotiflac
    emacs
    vim
    pfetch
    bonsai
    bat
    eza
    nh
    wineWow64Packages.full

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
   
    vesktop
    audacious
    audacious-plugins  # Adds Winamp skin support and extra audio effects
    osu-lazer-bin
    etterna
    # --- Extras for i3 session ---
    feh                

  ];
}
