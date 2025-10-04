{
  description = "Home Manager configuration of user";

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
  };

  outputs = { nixpkgs, home-manager, ... } @ inputs:
    let
      source = "git+https://git.sr.ht/~toastielad/home";
      system = {
        arch = "aarch64-linux";
        amd = "x86_64-linux";
      };

      homes = [
        {
          system = system.arch;
          username = "toastielad";
          hostname = "x13s";
        }
        {
          system = system.amd;
          username = "toastielad";
          hostname = "amddeck";
        }
      ];

      # Generate home configurations
      generatedHomemanagerConfigs = builtins.listToAttrs (map (home: {
        name = "${home.username}@${home.hostname}";
        value = home-manager.lib.homeManagerConfiguration {
          pkgs = import nixpkgs { system = home.system; config.allowUnfree = true; };
          modules = [
            # May need to change this later for individual configs
            ./home.nix
            {
              _module.args.username = home.username;
              _module.args.hostname = home.hostname;
            }
          ];
          extraSpecialArgs = { inherit source; };
        };
      }) homes);
    in {
      homeConfigurations = generatedHomemanagerConfigs; #{
        #"toastielad@armdeck" = home-manager.lib.homeManagerConfiguration {
        #  pkgs = import nixpkgs { system = system.arch; config.allowUnfree = true; };

        #  modules = [
        #    ./home.nix
        #    {
        #      _module.args.username = "toastielad";
        #      _module.args.hostname = "armdeck";
        #    }
        #  ];

        #  extraSpecialArgs = { inherit source; };
        #};
        #"user@amddeck" = home-manager.lib.homeManagerConfiguration {
        #  pkgs = nixpkgs.legacyPackages.${system.amd};

        #  # Specify your home configuration modules here, for example,
        #  # the path to your home.nix.
        #  modules = [ 
        #    ./home.nix
        #    {
        #      _module.args.username = "user";
        #      _module.args.hostname = "armdeck";
        #    }
        #  ];

        #  extraSpecialArgs = { inherit source; };

        #  # Optionally use extraSpecialArgs
        #  # to pass through arguments to home.nix
        #};
        #};

      nixosConfigurations.x13s = inputs.nixpkgs.lib.nixosSystem {
        system = system.arch;
        modules = [
          ./hosts/armdeck/configuration.nix
          inputs.nixos-x13s.nixosModules.default
          {
            nixos-x13s = {
              enable = true;
              kernel = "mainline";
            };
            networking.modemmanager.fccUnlockScripts = [];
            nixpkgs.config.allowUnfree = true;
          }
        ];

        extraSpecialArgs = { inherit source; };
      };
    };
}
