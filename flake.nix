{
  description = "plexlad home machines, with NixOS and home-manager";

  inputs = {
    # Specify the source of Home Manager and Nixpkgs.
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixos-x13s = {
      url = "github:BrainWart/x13s-nixos";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nur = {
      url = "github:nix-community/NUR";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    agenix = {
      url = "github:ryantm/agenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-snapd = {
      url = "github:nix-community/nix-snapd";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    #nixos-muvm-fex = {
    #  url = "github:nrabulinski/nixos-muvm-fex";
    #  inputs.nixpkgs.follows = "nixpkgs";
    #};
  };

  outputs = {
    nixpkgs,
    home-manager,
    agenix,
    ...
  } @ inputs: let
    source = "git+https://git.sr.ht/~toastielad/home";
    system = {
      arch = "aarch64-linux";
      amd = "x86_64-linux";
    };

    # configure your users
    # system = system type that you are using
    # username = the name of your user and home directory
    # hostname = computer configuration to use
    # config = name of the configuration kept in config
    homes = [
      {
        system = system.arch;
        username = "toastielad";
        hostname = "x13s";
        config = "canti";
      }
      {
        system = system.amd;
        username = "toastielad";
        hostname = "wsl";
        config = "canti";
      }
    ];

    # Generate home configurations
    generatedHomemanagerConfigs = builtins.listToAttrs (map (home: {
        name = "${home.username}@${home.hostname}";
        value = home-manager.lib.homeManagerConfiguration {
          pkgs = import nixpkgs {
            system = home.system;
            overlays = [
              inputs.nur.overlays.default
              #inputs.nixos-muvm-fex.overlays.default
              #(self: super: let
              #  x86pkgs = import builtins.path {
              #    system = "x86_64-linux";
              #    config.allowUnfree = true;
              #  };
              #in {
              #  inherit (x86pkgs) steam;
              #  box64 = super.box64;
              #})
            ];
            config.allowUnfree = true;
            config.allowBroken = true;
          };
          modules =
            [
              ./configs/${home.config}/home.nix
              agenix.homeManagerModules.default
              {
                _module.args.username = home.username;
                _module.args.hostname = home.hostname;
                _module.args.source = source;
                _module.args.inputs = inputs;
              }
            ]
            ++ (utils.validFiles ./configs/${home.config}/modules);
        };
      })
      homes);

    utils = import ./utils.nix {lib = nixpkgs.lib;};
  in {
    homeConfigurations = generatedHomemanagerConfigs;
    nixosConfigurations = {
      "x13s" = inputs.nixpkgs.lib.nixosSystem {
        system = system.arch;
        modules = [
          ./hosts/x13s/configuration.nix
          agenix.nixosModules.default
          inputs.nixos-x13s.nixosModules.default
          ({
            pkgs,
            lib,
            ...
          }: {
            nixos-x13s = {
              enable = true;
              kernel = "mainline";
              bluetoothMac = "02:00:00:00:00:01";
            };
            networking.modemmanager.fccUnlockScripts = [];
            nixpkgs.config.allowUnfree = true;
          })
          {
            _module.args = {inherit source;};
          }
          inputs.nix-snapd.nixosModules.default
          {
            services.snap.enable = true;
          }
        ];
      };
      "bigkahuna" = inputs.nixpkgs.lib.nixosSystem {
        system = system.amd;
        modules = [
          ./hosts/bigkahuna/configuration.nix
          agenix.nixosModules.default
          {
            nixpkgs.config.allowUnfree = true;
            _module.args = {inherit source;};
          }
        ];
      };
    };
  };
}
