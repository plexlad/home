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

      homeConfigurations = {
        system = system.arch;
        username = "toastielad";
        hostname = "armdeck";
        configFile = ./home.nix;
      };
    in {
      homeConfigurations = {
        "toastielad@armdeck" = home-manager.lib.homeManagerConfiguration {
          pkgs = import nixpkgs { system = system.arch; config.allowUnfree = true; };

          # Specify your home configuration modules here, for example,
          # the path to your home.nix.
          modules = [
            ./home.nix
            {
              _module.args.username = "toastielad";
              _module.args.hostname = "armdeck";
            }
          ];

          # Optionally use extraSpecialArgs to pass arguments to home.nix
        };
        "user@amddeck" = home-manager.lib.homeManagerConfiguration {
          pkgs = nixpkgs.legacyPackages.${system.amd};

          # Specify your home configuration modules here, for example,
          # the path to your home.nix.
          modules = [ 
            ./home.nix
            {
              _module.args.username = "user";
              _module.args.hostname = "armdeck";
            }
          ];

          extraSpecialArgs = { inherit source; };

          # Optionally use extraSpecialArgs
          # to pass through arguments to home.nix
        };
      };

      nixosConfigurations.armdeck = inputs.nixpkgs.lib.nixosSystem {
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
