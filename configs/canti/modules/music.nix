{pkgs, ...}: {
  programs.beets = {
    enable = true;
    settings = {
      directory = "/mnt/head-data/music";
      library = "~/.beets/musiclibrary.db";
      import = {
        copy = true;
      };
      plugins = ["musicbrainz" "chroma" "autobpm" "lyrics" "lastgenre" "badfiles"];
      lastgenre = {
        auto = true;
        source = "album";
        count = 1;
      };
      paths = {
        default = "$albumartist/$album/$track $title";
        singleton = "Non-Album/$artist/$title";
        comp = "Compilations/$album/$track $title";
      };
    };
  };
}
