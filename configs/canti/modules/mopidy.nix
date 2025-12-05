{
  pkgs,
  inputs,
  ...
}: {
  services.mopidy = {
    enable = true;
    extensionPackages = with pkgs; [
      mopidy-mpd
      mopidy-spotify
      mopidy-bandcamp
    ];
  };
}
