{ config, pkgs, ... }:

{
  home.username = "catniko";
  home.homeDirectory = "/home/catniko";
  home.stateVersion = "26.05";

  # Ensure ~/.local/bin is in PATH
  home.sessionPath = [ "$HOME/.local/bin" ];

  # ── Picom ────────────────────────────────────
  xdg.configFile."picom/picom.conf".source = ./home/picom.conf;

  # ── Scripts (~/.local/bin) ───────────────────
  home.file.".local/bin/dwm-status" = {
    source = ./home/bin/dwm-status;
    executable = true;
  };
  home.file.".local/bin/wallpaper-switcher" = {
    source = ./home/bin/wallpaper-switcher;
    executable = true;
  };

  # ── Kitty ────────────────────────────────────
  programs.kitty = {
    enable = true;
    font = {
      name = "JetBrainsMono Nerd Font";
      size = 11.0;
    };
    settings = {
      hide_window_decorations = "yes";
      window_padding_width = 10;
      confirm_os_window_close = 0;
      remember_window_size = "no";
      initial_window_width = "100c";
      initial_window_height = "28c";

      bold_font = "auto";
      italic_font = "auto";
      bold_italic_font = "auto";
      disable_ligatures = "never";

      cursor = "#ffffff";
      cursor_text_color = "#000000";
      cursor_shape = "block";
      cursor_blink_interval = 0;
      cursor_trail = 1;
      cursor_trail_decay = "0.1 0.3";

      background = "#000000";
      foreground = "#e6edf3";
      background_opacity = "1.0";
      selection_foreground = "#000000";
      selection_background = "#74c0fc";

      tab_bar_edge = "top";
      tab_bar_style = "powerline";
      tab_powerline_style = "slanted";
      active_tab_foreground = "#000000";
      active_tab_background = "#74c0fc";
      active_tab_font_style = "bold";
      inactive_tab_foreground = "#8b949e";
      inactive_tab_background = "#0d1117";

      color0 = "#000000";
      color8 = "#6e7681";
      color1 = "#ff6b6b";
      color9 = "#ff8787";
      color2 = "#51cf66";
      color10 = "#69db7c";
      color3 = "#fcc419";
      color11 = "#ffe066";
      color4 = "#4dabf7";
      color12 = "#74c0fc";
      color5 = "#cc5de8";
      color13 = "#e599f7";
      color6 = "#22b8cf";
      color14 = "#3bc9db";
      color7 = "#c9d1d9";
      color15 = "#ffffff";

      scrollback_lines = 10000;
      enable_audio_bell = "no";
      copy_on_select = "clipboard";
    };
  };

  # ── Fish ─────────────────────────────────────
  programs.fish = {
    enable = true;

    shellAliases = {
      # NixOS
      nhsw = "nh os switch /etc/nixos -H solstice";
      nhup = "nh os switch /etc/nixos -H solstice --update";
      nhtest = "nh os test /etc/nixos -H solstice";
      nhboot = "nh os boot /etc/nixos -H solstice";
      nhbuild = "nh os build /etc/nixos -H solstice";
      nhinfo = "nh os info";
      nhclean = "nh clean all";

      snconf = "emacs -nw /etc/nixos/configuration.nix";
      snpkgs = "emacs -nw /etc/nixos/pkgs.nix";
      snhardconf = "emacs -nw /etc/nixos/hardware-configuration.nix";
      snflake = "emacs -nw /etc/nixos/flake.nix";
      sndwm = "emacs -nw /etc/nixos/dwm.nix";
      sdwm = "emacs -nw /etc/nixos/dwm/config.h";
      snhome = "emacs -nw /etc/nixos/home.nix";

      # Programs
      sncava = "emacs -nw ~/.config/cava/config";

      # Other
      wp = "~/.local/bin/wallpaper-switcher";
      emac = "emacs -nw";
      grep = "grep --color=auto";
      diff = "diff --color=auto";
    };

    functions = {
      fish_prompt = ''
        set_color brwhite
        echo -n "$USER@solstice "

        set_color cyan
        echo -n (prompt_pwd)

        # Git branch
        if git rev-parse --is-inside-work-tree >/dev/null 2>&1
            set_color yellow
            echo -n " "(git branch --show-current)
        end

        set_color blue
        echo -n " > "

        set_color normal
      '';
    };

    interactiveShellInit = ''
      set -gx EDITOR "emacs -nw"

      if type -q eza
          alias ls='eza --icons=auto --group-directories-first'
          alias la='eza -a --icons=auto --group-directories-first'
          alias ll='eza -la --icons=auto --git --group-directories-first'
          alias lt='eza --tree --level=2 --icons=auto --group-directories-first'
      end

      if type -q bat
          alias cat='bat --paging=never --style=plain'
          alias less='bat --paging=always'
      end

      set -g fish_color_command 4dabf7 --bold
      set -g fish_color_error ff6b6b --bold
      set -g fish_color_param e6edf3
      set -g fish_color_option 22b8cf
      set -g fish_color_quote 51cf66
      set -g fish_color_redirection fcc419
      set -g fish_color_comment 6e7681
      set -g fish_color_autosuggestion 555d66
    '';
  };
}
