{
  pkgs,
  username,
  hostname,
  source,
  ...
}: let
  # Username and hostname are entered as args

  # Adds configuration options based on the host
  # Needs options per edited files
  hostOptions = {
    # Thinkpad x13s
    armdeck = [
      {
        from = ./src/sway/config;
        to = "${dirs.config}/sway/config";
        options = {
          swayOutput = ''output eDP-1 resolution 1920x1080 position 1920,0
output DP-1 resolution 1920x1080 position 0,0'';
          lightCmd = "${pkgs.light}/bin/light";
        };
      }
      {
        from = ./src/ghostty/config;
        to = "${dirs.config}/ghostty/config";
        options = {
          theme = "dark:Builtin Solarized Dark,light:Builtin Solarized Light";
        };
      }
      {
        from = ./src/waybar/style.css;
        to = "${dirs.config}/waybar/style.css";
        options = {
          inherit username;
        };
      }
    ];

    # Literally the default
    default = [
      {
        from = ./src/sway/config;
        to = "${dirs.config}/sway/config";
        options = {
          swayOutput = '''';
        };
      }
      {
        from = ./src/ghostty/config;
        to = "${dirs.config}/ghostty/config";
        options = {
          theme = "dark:everforest-dark,light:everforest-light";
        };
      }
      {
        from = ./src/waybar/style.css;
        to = "${dirs.config}/waybar/style.css";
        options = {
          inherit username;
        };
      }
    ];
  };

  dirs = {
    home = "/home/${username}";
    config = "/home/${username}/.config";
  };

  filesToMap = {
    home = {
      "${dirs.home}/.p10k.zsh" = ./src/zsh/.p10k.zsh;
      "${dirs.home}/.local/bin/style_wofi.sh" = ./src/wofi/style_wofi.sh;
    };
    config = {
      "nvim/init.lua" = ./src/nvim/init.lua;
      "nvim/lua" = ./src/nvim/lua;
      "mpd/mpd.conf" = ./src/mpd/mpd.conf;
      "rmpc" = ./src/rmpc;
      "ghostty/themes" = ./src/ghostty/themes;
      "waybar/config" = ./src/waybar/config;
      "wofi/config" = ./src/wofi/config;
      "hypr" = ./src/hypr;
    };
  };

  # Used to map files to their source paths
  toSource = configDirName: dotfilesPath: {
    source = dotfilesPath;
    recursive = true;
    executable = true;
  };

  # Used to process a host option into the home file format
  processHostOption = entry: {
    name = entry.to;
    value = {
      source = pkgs.substitute {
        src = entry.from;
        substitutions = builtins.concatLists (
          builtins.map (optionName: [
            "--subst-var-by"
            optionName
            entry.options.${optionName}
          ]) (builtins.attrNames entry.options)
        );
      };
    };
  };

  # Boilerplate to turn the output of processHostOption to home file format
  optionToHomeFiles = option:
    builtins.listToAttrs (
      builtins.map processHostOption option
    );

  templatedHomeFiles =
    if builtins.hasAttr hostname hostOptions
    then optionToHomeFiles hostOptions.${hostname}
    else optionToHomeFiles hostOptions.default;
  # Fancy scripting magic
  homeFiles = pkgs.lib.mapAttrs toSource filesToMap.home;
  configFiles = pkgs.lib.mapAttrs toSource filesToMap.config;
in {
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "24.11"; # Please read the comment before changing.

  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  home.username = username;
  home.homeDirectory = dirs.home;
  home.file = homeFiles // templatedHomeFiles;
  xdg.configFile = configFiles;

  # Self update
  programs.home-manager.enable = true;

  # Shell Aliases
  home.shellAliases = {
    g = "lazygit";
    l = "ls";
    ls = "eza";
    ll = "eza -alh";
    t = "tmux";
    v = "nvim";
    # System building functionality
    # Intent is to be able to test but also build self
    hms = "home-manager switch --flake";
    hmg = "home-manager switch --flake ${source}#${username}@${hostname}";
    nrs = "sudo nixos-rebuild switch --flake";
    nrg = "sudo nixos-rebuild switch --flake ${source}#${hostname}";
  };

  # Shell configuration (don't forget to set shell to zsh!)
  programs.zsh = {
    autosuggestion.enable = true;
    enable = true;
    # Includes powerlevel10k, scripts, kubectl setup, and zoxide setup
    initContent = ''
      # powerlevel10k
      source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme
      source ~/.p10k.zsh
      ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#586e75'

      # kubernetes stuff
      export PATH=$PATH:$HOME/.arkade/bin/:$HOME/.scripts
      export KUBECONFIG=$HOME/.kube/config

      # restart pywal colors
      (cat ~/.cache/wal/sequences &)
      
      # zoxide for fancy cd
      eval "$(${pkgs.zoxide}/bin/zoxide init --cmd cd zsh)"
    '';
  };

  # Multiplexer config
  programs.tmux = {
    enable = true;
    shell = "${pkgs.zsh}/bin/zsh";
    terminal = "tmux-256color";
    historyLimit = 10000;
    mouse = true;
    newSession = true;
    extraConfig = ''
bind-key r source-file ~/.tmux.conf

bind-key -n C-h select-pane -L
bind-key -n C-j select-pane -D
bind-key -n C-k select-pane -U
bind-key -n C-l select-pane -R
    '';
    plugins = [
      {
        plugin = pkgs.tmuxPlugins.mkTmuxPlugin {
          pluginName = "tpm";
          version = "1-8-2025";
          src = pkgs.fetchFromGitHub {
            owner = "tmux-plugins";
            repo = "tpm";
            rev = "99469c4a9b1ccf77fade25842dc7bafbc8ce9946";
            hash = "sha256-hW8mfwB8F9ZkTQ72WQp/1fy8KL1IIYMZBtZYIwZdMQc=";
          };
        };
        extraConfig = ''
          set -g @plugin 'tmux-plugins/tpm'
          set -g @plugin 'tmux-plugins/tmux-sensible'
        '';
      }
      {
        plugin = pkgs.tmuxPlugins.mkTmuxPlugin {
          pluginName = "tmux-gruvbox";
          version = "1-8-2025";
          src = pkgs.fetchFromGitHub {
            owner = "egel";
            repo = "tmux-gruvbox";
            rev = "65d5df09095b93e787942f1246f2f7f557496560";
            hash = "sha256-ol8CKXzxpki8+AFgPZoAXIrShSCcM7T+YB33jJTMEig=";
          };
        };
        extraConfig = ''
          set -g @plugin 'egel/tmux-gruvbox'
          set -g @tmux-gruvbox 'dark'
        '';
      }
    ];
    prefix = "C-a";
  };

  programs.git = {
    enable = true;
    userEmail = "brock@deplex.us";
    userName = "plexlad";
  };

  # Tools
  home.packages = with pkgs; [
    # system tools
    neovim
    tmux
    ripgrep
    git
    bash
    lazygit
    keepassxc
    tailscale
    fzf
    zoxide
    eza
    fd
    ghostty
    impala

    # window manager
    # Make sure to install sway on your distro!
    sway
    ly
    wofi
    waybar
    swaylock
    mpvpaper
    pywal16
    imagemagick
    light
    wl-clipboard # Make clipboard work
    grim # screenshot
    slurp # region selection
    bluetuith
    libreoffice
    # current password manager and email
    hydroxide
    aerc

    # for coding purposes
    tree-sitter # Used with neovim grammars
    gcc
    go
    gopls
    lua
    stylua
    lua-language-server
    luajitPackages.luarocks
    nodejs
    zulu
    ruby
    nil
    alejandra
    rustup
    trunk
    zig
    gh
    R
    rstudio
    live-server # html
    # kubernetes development
    kubectl
    arkade
    k9s

    # fun
    mpd # local music listening
    rmpc # local music listening client
    reaper
    discordo
    webcord
    # goose-cli # AI CLI

    # fonts
    maple-mono.variable
    nerd-fonts.jetbrains-mono
  ];

  home.sessionVariables = {
    EDITOR = "nvim";
    KUBECONFIG = "~/.kube/config";
  };

  home.pointerCursor = {
    # Include configuration generation for things I may want
    enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Classic";
    dotIcons.enable = true;
    gtk.enable = true;
    hyprcursor.enable = true;
    sway.enable = true;
    x11.enable = true;
  };

  fonts.fontconfig.enable = true;

  # hydroxide and pywal15 service
  systemd.user.services = {
    hydroxide = {
      Unit = {
        Description = "Hydroxide Mail Sync Service";
        After = [ "network-online.target" ];
        Wants = [ "network-online.target" ];
      };
      Service = {
        ExecStart = "${pkgs.hydroxide}/bin/hydroxide serve";
        Restart = "on-failure";
        RestartSec = 10;
      };
      Install = {
        WantedBy = [ "default.target" ];
      };
    };
    pywal16 = {
      Unit = {
        Description = "Restore pywal16 colorscheme on login";
        After = [ "graphical-session.target" ];
        Wants = [ "graphical-session.target" ];
      };
      Service = {
        Type = "oneshot";
        ExecStart = "${pkgs.pywal16}/bin/wal -R";
        RemainAfterExit = true;
      };
      Install = {
        WantedBy = [ "default.target" ];
      };
    };
  };
}
