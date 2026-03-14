{pkgs, lib, ...}: let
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

  dwl-patched = pkgs.dwl.overrideAttrs (old: {
    configH = ../src/dwl/config.h;
    enableXWayland = true;
    buildInputs = (old.buildInputs or []) ++ [
      pkgs.libdrm
      pkgs.fcft
    ];
    patches = (old.patches or []) ++ [
      (pkgs.fetchpatch {
        url = "https://codeberg.org/dwl/dwl-patches/raw/branch/main/patches/bar/bar-0.7.patch";
        sha256 = "sha256-WbT3wp3hIp6ixud9q27F+hn7zq/4be6ZUpGWtCWX9tw=";
      })
    ];
  });
in {
  home.packages = with pkgs; [
    # system tools
    #neovim # code/text editor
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
    man

    # window manager
    # make sure to install the one of your choice on your system!
    sway
    dwl-patched
    wofi
    waybar
    swaylock
    mpvpaper
    hyprland
    hyprlock
    hypridle
    hyprmon

    # utility
    wiremix # pipewire volume mixer
    mixxx # alsa volume mixer
    protonvpn-gui # vpn
    proton-vpn-cli # protonvpn cli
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
    mopidy-argos # music gui for listening for mopidy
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

    # radio
    chirp # for programming radios
    satdump # satellite decoder
    gqrx # sdr software
    fm-tune # for audio processing
    radioboat # internet radio
    sdrpp # sdr software
    cubicsdr # sdr software

    # music making


    # for coding purposes
    tree-sitter # Used with neovim grammars
    gcc
    libgcc
    glibc
    glibcInfo
    man-pages
    gnumake
    go
    gopls
    air # for making go pleasant
    lua
    stylua
    lua-language-server
    luajitPackages.luarocks
    nodejs
    pnpm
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
    krew
    (kubernetes-helm.overrideAttrs (old: {
      postInstall = (old.postInstall or "") + ''
        mv $out/bin/helm $out/bin/helm-kubectl
      '';
    }))
    arkade
    k9s
    argocd
    dotnet-sdk_10
    omnisharp-roslyn
    sphinx

    # other
    reaper # DAW
    helm # vst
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
