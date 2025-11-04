{pkgs, ...}: {
  home.packages = with pkgs; [
    # system tools
    neovim # code/text editor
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
    swww
    unzip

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

    # utility
    hydroxide # protonmail email server
    aerc # terminal email client
    pywal16 # colorscheme generation
    pywalfox-native # firefox colorscheme
    imagemagick # colorscheme backend
    grim # screenshot
    slurp # region selection
    swappy # screenshot annotation
    bluetuith # bluetooth manager
    libreoffice # office suite
    mpd # local music listening
    mpc # local music control
    rmpc # local music listening client
    zathura # pdf viewer
    ranger # file manager
    hyprpicker # color picker
    vscodium # for class work
    pavucontrol # volume control
    protonvpn-cli # vpn
    bitwarden-desktop # password manager
    bitwarden-cli
    audacity # audio editing
    prismlauncher # minecraft launcher
    #zotero # reference manager
    chromium # alternative browser
    notesnook # note taking app
    logseq # other testing for note taking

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
    kubernetes-helm
    arkade
    k9s
    argocd
    dotnet-sdk
    omnisharp-roslyn

    # other
    reaper
    discordo
    vesktop
    fastfetch
    tor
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
