{
  pkgs,
  username,
  hostname,
  source,
  lib,
  ...
}: let
  dirs = {
    home = "/home/${username}";
    config = "/home/${username}/.config";
  };
  
  # file farms to be moved around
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
      "wofi" = ./src/wofi;
      "hypr" = ./src/hypr;
      "aerc/aerc.conf" = ./src/aerc/aerc.conf;
      "aerc/binds.conf" = ./src/aerc/binds.conf;
      #"mopidy" = ./src/mopidy;
    };
  };

  # Adds configuration options based on the host
  # Needs options per edited files
  hostOptions = {
    # Thinkpad x13s
    x13s = [
      {
        from = ./src/sway/config;
        to = "${dirs.config}/sway/config";
        options = {
          swayOutput = ''            output eDP-1 resolution 1920x1080 position 1920,0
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


  # [composer]
  # editor=nvim +'set showtabline=0'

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
  # configuration starts here
  imports = [];

  home.stateVersion = "24.11";

  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  home.username = username;
  home.homeDirectory = dirs.home;
  home.file = homeFiles // templatedHomeFiles;
  xdg.configFile = configFiles;
  xdg.configHome = dirs.config;

  # Self update
  programs.home-manager.enable = true;

  programs.git = {
    enable = true;
    settings.user.email = "brock@deplex.us";
    settings.user.name = "plexlad";
  };

  # Tools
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
}
