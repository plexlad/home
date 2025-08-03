{ config, pkgs, ... }:
rec {
  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  home.username = "user";
  home.homeDirectory = "/home/user"; # DO NOT ADD AN ENDING SLASH HERE

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "24.11"; # Please read the comment before changing.

  # Self update
  programs.home-manager.enable = true;

  # Shell configuration (don't forget to set shell to zsh!)
  programs.zsh = {
    autosuggestion.enable = true;
    enable = true;
    # Launch tmux automatically
    initExtra = ''
source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme
source ~/.p10k.zsh

export PATH=$PATH:$HOME/.arkade/bin/:$HOME/.scripts
export KUBECONFIG=$HOME/.kube/config

if [ "$TMUX" = "" ]; then tmux; fi
'';
  };

  # TODO Make these files more concise and automatic

	# powerlevel10k settings
  home.file."${home.homeDirectory}/.p10k.zsh" = { source = ./src/zsh/.p10k.zsh; executable = true; };

  # Custom scripts
  home.file."${home.homeDirectory}/.scripts" = { source = ./src/scripts; executable = true; };

  # Taskwarrior
  home.file."${home.homeDirectory}/.taskrc" = {
    source = ./src/.taskrc; 
  };

  # Opencode
  home.file."${home.homeDirectory}/.config/opencode" = {
    source = ./src/opencode;
    recursive = true;
  };

  # Neovim
  home.file."${home.homeDirectory}/.config/nvim/init.lua" = {
    source = ./src/nvim/init.lua;
  };

  home.file."${home.homeDirectory}/.config/nvim/lua" = {
    source = ./src/nvim/lua;
    recursive = true;
  };

  # Music Player Damon (FLAC!) (MPD)
  home.file."${home.homeDirectory}/.config/mpd/mpd.conf" = {
    source = ./src/mpd/mpd.conf;
  };

  # RMPC (mpd client)
  home.file."${home.homeDirectory}/.config/rmpc" = {
    source  = ./src/rmpc;
    recursive = true;
  };

  # Ghostty
  home.file."${home.homeDirectory}/.config/ghostty" = {
    source = ./src/ghostty;
    recursive = true;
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

bind-key h select-panel -L
bind-key j select-panel -D
bind-key k select-panel -U
bind-key l select-panel -R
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
    taskwarrior
    hydroxide # Bridge with protonmail

    # window manager
    #swayfx
    #waybar
    #yofi
    
    # For coding purposes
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
    php84Packages.composer
    php
    python313Packages.pip
    nil
    rustup
    trunk

    # Kubernetes development
    kubectl
    arkade
    k9s

    # Fun
    spot # Spotify music listening
    mpd  # Local music listening
    rmpc # Local music listneing client
    # goose-cli # AI CLI
  ];

  home.sessionVariables = {
    EDITOR = "nvim";
    KUBECONFIG = "~/.kube/config";
  };

  # SSH
  programs.ssh.enable = true;
}
