# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).
{pkgs, ...}: {
  imports = [
    ./hardware-configuration.nix
  ];

  # Use the systemd-boot EFI boot loader.
  # enable this for boot issues
  # we are using grub for dual boot potential
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "armdeck";

  time.timeZone = "America/Denver";

  # stuff to get the computer working and looking nice
  services = {
    pipewire = {
      enable = true;
      pulse.enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      jack.enable = true;
    };
    libinput.enable = true;
    xserver.enable = true;
    greetd = {
      enable = true;
      settings = {
        default_session = {
          command = "${pkgs.tuigreet}/bin/tuigreet --time --cmd start-hyprland"; # or your WM
          user = "greeter";
        };
      };
    };

    desktopManager.gnome.enable = true;
    gnome.gnome-keyring.enable = true;
  };

  users.users.toastielad = {
    isNormalUser = true;
    extraGroups = [ 
      "wheel"
      "networkManager"
      "docker"
      "kvm"
      "adbusers"
      "kvm"
      "plugdev"
      "dialout"
    ];
    shell = pkgs.zsh;
  };

  programs.zsh.enable = true;

  security.polkit.enable = true;

  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.systemPackages = with pkgs; [
    vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    wget
    curl
    systemd
    fex
    #steam
    waydroid-helper # for setting up android inputs
  ];

  systemd = {
    packages = [ pkgs.waydroid-helper ];
    services.waydroid-mount.wantedBy = [ "multi-user.target" ];
  };

  # Added wayland tiling window managers
  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
  };
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };
  programs.niri.enable = true;
  programs.xwayland.enable = true;
  programs.dwl = {
    enable = true;
    #    package = 
  };

  environment.sessionVariables = {
    WLR_NO_HARDWARE_CURSORS = "1";
    NIXOS_OZONE_WL = "1";
  };

  hardware.graphics.enable = true;

  #fonts.packages = with pkgs; [];

  # nice looking boot menu
  boot.plymouth = {
    enable = true;
    theme = "red_loader";
    themePackages = with pkgs; [
      (adi1090x-plymouth-themes.override {
        selected_themes = ["red_loader"];
      })
    ];
  };

  boot.kernelParams = [
    "quiet"
    "splash"
    "boot.shell_on_fail"
    "loglevel=3"
    "systemd.show_status=auto"
    "rd.udev.log_priority=3"
    "console=tty1"
    "ath11k_pci.disable_hw_crypto=1"
  ];

  boot.loader.timeout = 3;

  nix.settings.experimental-features = ["nix-command" "flakes" "pipe-operators"];
  nixpkgs.config.allowUnsupportedSystem = true;

  services.tailscale.enable = true;

  hardware.bluetooth = {
    enable = true;
    settings = {
      General = {
        Experimental = true;
      };
    };
  };
  services.blueman.enable = true;

  #programs.steam.enable = true;
  hardware.opengl.enable = true;

  #virtualisation.docker = {
  #  enable = true;
  #  rootless = { enable = true; setSocketVariable = true; };
  #};

  # for waydroid
  virtualisation.waydroid.enable = true;
  networking.nftables.enable = true;
  networking.firewall.package = pkgs.iptables-nftables-compat;

  services.flatpak.enable = true;

  system.stateVersion = "25.05"; # Did you read the comment?

  # GrapheneOS install
  #programs.adb.enable = true;

  boot.loader.systemd-boot.configurationLimit = 5;

  networking = {
    networkmanager = {
      enable = true;
      #wifi.backend = "iwd";
    };
    wireless = {
      enable = true;
      #      iwd = {
      #        enable = true;
      #        settings = {
      #          General = {
      #            EnableNetworkConfiguration = true;
      #          };
      #          Scan = {
      #            DisablePeriodicScan = true;
      #          };
      #          DriverQuirks = {
      #            DefaultInterface = false;
      #          };
      #          Network = {
      #            EnableIPv6 = true;
      #          };
      #          Settings = {
      #            AutoConnect = true;
      #          };
      #        };
      #      };
      #    };
    };
  };

  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
    defaultNetwork.settings.dns_enabled = true;
  };

  boot.kernelModules = [ "kvm" "joydev" ];
  virtualisation.kvmgt.enable = true;
}
