{
  description = "My system :D";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";

    flake-utils.url = "github:numtide/flake-utils";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nvf = {
      url = "github:NotAShelf/nvf";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    agenix = {
      url = "github:ryantm/agenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    claude-desktop-nix-flake.url = "github:dprin/claude-desktop-nix-flake";
  };

  outputs = {
    nixpkgs,
    home-manager,
    nvf,
    agenix,
    claude-desktop-nix-flake,
    ...
  }: let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
    defaultModules = [
      home-manager.nixosModules.default
      nvf.nixosModules.default

      ./options.nix
      ./configuration.nix
      ./modules
    ];
  in {
    formatter.${system} = pkgs.nixpkgs-fmt;
    nixosConfigurations."prin" = nixpkgs.lib.nixosSystem {
      modules =
        defaultModules
        ++ [
          agenix.nixosModules.default
          ./users/prin
        ];
    };

    nixosConfigurations."yousefe" = nixpkgs.lib.nixosSystem {
      modules =
        defaultModules
        ++ [
          ./users/yousefe

          claude-desktop-nix-flake.nixosModules.default
          {
            nixpkgs.config.allowUnfree = true;
            programs.claude-desktop.enable = true;
          }
        ];
    };
  };
}
