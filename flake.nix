{
  description = "Home Manager configuration of user";

  inputs = {
    # Specify the source of Home Manager and Nixpkgs.
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, home-manager, ... }:
    let
      system = {
        arch = "aarch64-linux";
        amd = "x86_64-linux";
      };
    in {
      homeConfigurations = {
        "user@armdeck" = home-manager.lib.homeManagerConfiguration {
          pkgs = nixpkgs.legacyPackages.${system.arch};

          # Specify your home configuration modules here, for example,
          # the path to your home.nix.
          modules = [ 
            ./home.nix
            {
              _module.args.username = "user";
              _module.args.hostname = "armdeck";
            }
          ];

          # Optionally use extraSpecialArgs
          # to pass through arguments to home.nix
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

          # Optionally use extraSpecialArgs
          # to pass through arguments to home.nix
        };
      };
    };
}
