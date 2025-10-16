# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, lib, pkgs, ... }:
let
  username = "toastielad";
  tailscaleIp = "100.71.139.6";
in {
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "bigkahuna"; # Define your hostname.
  networking.networkmanager.enable = true;  # Easiest to use and most distros use this by default.

  time.timeZone = "America/Denver";

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.${username} = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkManager" ]; # Enable ‘sudo’ for the user.
      #systemd.services.copyK3sKubeconfig = {
      #  description = "Copy k3s kubeconfig to user's home directory";
      #  after = [ "k3s.service" ];
      #  wantedBy = [ "multi-user.target" ];
      #  serviceConfig = {
      #    Type = "oneshot";
      #    ExecStart = "${pkgs.coreutils}/bin/cp /etc/rancher/k3s/k3s.yaml /home/${username}/.kube/config";
      #    ExecStartPost = "${pkgs.coreutils}/bin/chown ${username}:${username} /home/${username}/.kube/config";
      #    RemainAfterExit = true;
      #  };
      #  install.wantedBy = [ "multi-user.target" ];
      #};
  };

  environment.systemPackages = with pkgs; [
    vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    wget
    git
    parted
    nfs-utils
  ];

  services.tailscale = {
    enable = true;
    openFirewall = true;
  };
  
  services.openssh = {
    enable = true;
    settings = {
      PermitRootLogin = "prohibit-password";
      PasswordAuthentication = true;
    };
  };

  services.k3s = {
    enable = true;
    role = "server";
    extraFlags = [
      "--advertise-address=${tailscaleIp}"
      "--tls-san=${tailscaleIp}"
      "--write-kubeconfig-mode=0644"
    ];
  };

  virtualisation.docker.enable = true;

  networking.firewall = {
    enable = true;
    trustedInterfaces = [ "tailscale0" ];
    allowedTCPPorts = [
      22   # ssh
      6443 # k3s
    ];
    allowedUDPPorts = [
      8472 # internode networking k3s (not active but could be used)
    ];
  };

  nix.settings.experimental-features = ["nix-command" "flakes" "pipe-operators"];

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "25.05"; # Did you read the comment?
}
