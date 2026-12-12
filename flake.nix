{
  description = "NixOS configurations for nuc10 and tpt470";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    agenix = {
      url = "github:ryantm/agenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nur = {
      url = "github:nix-community/NUR";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      nixpkgs-unstable,
      home-manager,
      agenix,
      nur,
      nix-index-database,
      ...
    }:
    let
      system = "x86_64-linux";

      overlays = import ./modules/overlays.nix { inherit nur; };

      unstable = import nixpkgs-unstable {
        inherit system;
        config.allowUnfree = true;
        overlays = overlays.unstable;
      };

      hosts = {
        nuc10 = {
          isLaptop = false;
          wifiDevice = "wlp0s20f3";
        };
        tpt470 = {
          isLaptop = true;
          wifiDevice = "wlp4s0";
        };
      };

      mkHost =
        name:
        nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = {
            inherit unstable overlays agenix;
            inherit (hosts.${name}) isLaptop wifiDevice;
          };
          modules = [
            (./. + "/hosts/${name}/default.nix")
            home-manager.nixosModules.home-manager
            agenix.nixosModules.default
            nix-index-database.nixosModules.default
            {
              programs.nix-index.package = nix-index-database.packages.${system}.nix-index-with-stable-db;
            }
          ];
        };
    in
    {
      nixosConfigurations = builtins.mapAttrs (name: _: mkHost name) hosts;

      formatter.${system} = nixpkgs.legacyPackages.${system}.nixfmt-tree;
    };
}
