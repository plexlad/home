{pkgs, ...}: let
  #zoteroPackage = pkgs.stdenv.mkDerivation {
  #  name = "zotero";
  #  version = "8.0-beta.13"
  #  src = pkgs.fetchurl {
  #    url = "https://www.zotero.org/download/client/dl?platform=linux-arm64&channel=beta";
  #    sha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
  #  };

  #  buildPhase = "mkdir -p $out/opt/zotero";
  #  installPhase = ''
  #    cp -r $src/* $out/opt/zotero/
  #  '';
  #};
in {
  home.packages = with pkgs; [
    # system tools
    neovim # code/text editor
    helix # alternative code/text editor
    tmux # terminal multiplexer
    ripgrep # grep replacement
    git
    bash
    lazygit # git tui
    keepassxc # password manager
    tailscale # vpn with local machine support
    fzf # fuzzy finder
    zoxide # btter cd
    eza # ls replacement
    fd # better find
    ghostty # default terminal
    impala # wifi tui
    bat # better cat
    wl-clipboard # Make clipboard work
    swww # wallaper
    unzip # for extracting files
    killall # for scripts
    muvm # virtual machine manager (steam)

    # window manager
    # make sure to install the one of your choice on your system!
    # sway
    wofi
    waybar
    swaylock
    mpvpaper
    # hyprland
    hyprlock
    hypridle
    hyprmon

    # utility
    wiremix # pipewire volume mixer
    hydroxide # protonmail email server
    aerc # terminal email client
    pywal16 # colorscheme generation
    pywalfox-native # firefox colorscheme
    imagemagick # colorscheme backend
    grim # screenshot
    slurp # region selection
    swappy # screenshot annotation
    bluetui # bluetooth manager
    libreoffice # office suite
    mpd # local music listening
    mpc # local music control
    rmpc # local music listening client
    zathura # pdf viewer
    ranger # file manager
    hyprpicker # color picker
    vscodium # for class work
    pavucontrol # volume control
    #protonvpn-gui # vpn
    bitwarden-desktop # password manager
    bitwarden-cli
    audacity # audio editing
    prismlauncher # minecraft launcher
    #zotero # reference manager
    chromium # alternative browser
    notesnook # note taking app
    logseq # other testing for note taking
    speedcrunch # calculators
    fex # compatibility layer (for steam!)
    bash # for use with fex
    box64 # for use with steam
    box86 # for use with steam
    squashfuse # for use with fex
    squashfsTools # for use with fex
    ragenix # encryption tooling
    #(pkgs.callPackage ../muvm.nix {})
    #heroic # games
    #lutris # games
    #steam-run
    signal-desktop # messaging app
    signal-cli # messaging app cli
    hut # sourcehut cli

    # for coding purposes
    tree-sitter # Used with neovim grammars
    gcc
    gnumake
    go
    gopls
    air # for making go pleasant
    lua
    stylua
    lua-language-server
    luajitPackages.luarocks
    nodejs
    deno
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
    kubernetes-helm
    arkade
    k9s
    argocd
    dotnet-sdk
    omnisharp-roslyn
    sphinx

    # other
    reaper
    audacity
    obs-studio
    vesktop
    fastfetch
    tor
    typst # document preparation system
    typst-live
    #tor-browser

    # fonts
    maple-mono.variable
    nerd-fonts.jetbrains-mono

    # custom wallpaper changer script
    (python3.withPackages (ps:
      with ps; [
        pillow
        tkinter
      ]))
    libnotify
  ];
}
