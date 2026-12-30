{
  description = "My Home Manager configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    openspec = {
      url = "github:Fission-AI/OpenSpec";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-claude-code.url = "github:ryoppippi/nix-claude-code";
  };

  outputs =
    { nixpkgs, home-manager, openspec, nix-claude-code, ... }:
    let
      private = import ./private.nix;
      system = "x86_64-linux";
      pkgs = import nixpkgs {
        inherit system;

        config.allowUnfreePredicate = pkg:
          builtins.elem (nixpkgs.lib.getName pkg) [
            "claude"
          ];
      };
    in
    {
      # install.sh から flake.lock で固定された版の home-manager CLI を使うため
      packages.${system}.home-manager = home-manager.packages.${system}.default;

      homeConfigurations.default = home-manager.lib.homeManagerConfiguration {
        inherit pkgs;

        extraSpecialArgs = {
          inherit openspec nix-claude-code;
          dotfiles = builtins.readFile ./.dotfiles-path;
        };

        modules = [
          ./home.nix
          {
            home.username = private.username;
            home.homeDirectory = "/home/${private.username}";
          }
        ];
      };
    };
}
