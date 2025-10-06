# homedeck

my home computer configurations, including NixOS and home-manager
configurations. the goal is to have a standardized flake that will be used on
my typical computers. nixos configuration is minimal, with home-manager being
used for customization.

pywal16 is used for color theming across relevant apps.

zsh is primary shell.

each configuration has a name. the only available one for the moment is canti.

## current list of integrations (updated 10/3/2025)

- ghostty
- hyprland
- music player daemon (mpd)
- neovim
- rusty music player client (rmpc) (for mpd)
- custom scripts (test scripts for normal use)
- waybar
    - config currently from [here](https://github.com/elifouts/Dotfiles) with adjustments
- wofi
- zsh
- swww

## current list of window managers

- lenovo thinkpad x13s
    - display manager: ly
    - sway
    - hyprland
        - vibecoded wallpaper script (need to make one that doesn't suck ass)
    - gnome (though not really any config)
    - zsh
