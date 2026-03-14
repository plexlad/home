{pkgs, source, username, hostname, config, ...}: {
  # Shell Aliases
  home.shellAliases = {
    g = "lazygit";
    l = "ls";
    ls = "eza";
    ll = "eza -alh";
    t = "tmux";
    v = "nvim";
    e = "exit";
    # System building functionality
    # Intent is to be able to test but also build self
    hms = "home-manager switch --flake";
    hmg = "home-manager switch --flake ${source}#${username}@${hostname}";
    nrs = "sudo nixos-rebuild switch --flake";
    nrg = "sudo nixos-rebuild switch --flake ${source}#${hostname}";
    big-build = "sudo nixos-rebuild --flake .#bigkahuna --target-host toastielad@bigkahuna --build-host toastielad@bigkahuna --sudo --ask-sudo-password switch";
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

      set -gq allow-passthrough on
      set -g visual-activity off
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


}
