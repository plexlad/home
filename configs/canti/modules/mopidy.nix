{
  pkgs,
  inputs,
  config,
  ...
}: {
  home.packages = with pkgs; [
    mopidy
  ];
  services.mopidy = {
    enable = true;
    extensionPackages = with pkgs; [
      mopidy-local
      mopidy-mpd
      mopidy-bandcamp
    ];
    settings = {
      file = { # host files
        enabled = true;
        media_dirs = [
          "~/files/decimal/20-29_tech/22_digital_home/22.02_music"
        ];
        follow_symlinks = true;
        show_dotfiles = false;
      };
      local = { # scanning local library
        enabled = true;
        media_dir = "~/files/decimal/20-29_tech/22_digital_home/22.02_music";
        scan_timeout = 1000;
        scan_follow_symlinks = true;
      };
      mpd = { # for compatibility with mpd clients
        enabled = true;
        hostname = "127.0.0.1";
        port = 6600;
        max_connections = 3;
        connection_timeout = 60;
      };
      http = { # web frontend
        enabled = true;
        hostname = "::";
        port = 6680;
      };
      audio = { # audio output
        output = "pulsesink"; # pulseaudio
        buffer_time = 16192;
      };
      iris = {
        enabled = true;
      };
      core = {
        cache_dir = "~/.cache/mopidy";
        data_dir = "~/.local/share/mopidy";
        restore_state = true;
      };
    };
  };
}
