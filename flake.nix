{
  description = "`home-manager` configuration for `mbana` targeting multiple architectures.";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11"; # "27.05"
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-index-database.url = "github:nix-community/nix-index-database";
    nix-index-database.inputs.nixpkgs.follows = "nixpkgs";

    flake-utils.url = "github:numtide/flake-utils";
    treefmt-nix.url = "github:numtide/treefmt-nix";

    nixgl.url = "github:nix-community/nixGL";

    # hyprland.url = "github:hyprwm/Hyprland";
    # hyprland-plugins = {
    #   url = "github:hyprwm/hyprland-plugins";
    #   inputs.hyprland.follows = "hyprland";
    # };
    # hyprland-contrib = {
    #   url = "github:hyprwm/contrib";
    #   inputs.nixpkgs.follows = "hyprland/nixpkgs";
    # };

    # agenix.url = "github:ryantm/agenix";
    # agenix.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    inputs@{
      nixpkgs,
      nixpkgs-unstable,
      treefmt-nix,
      home-manager,
      flake-utils,
      nix-index-database,
      nixgl,
      # agenix,
      ...
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        username = builtins.getEnv "USER";
        homeDirectory = builtins.getEnv "HOME";
        pkgs = import nixpkgs {
          inherit system;
          overlays = [ nixgl.overlay ];
        };
        pkgsUnstable = import nixpkgs-unstable {
          inherit system;
          overlays = [ nixgl.overlay ];
        };
      in
      {
        formatter = treefmt-nix.lib.mkWrapper pkgs ./treefmt.nix;
        legacyPackages.homeConfigurations."${username}" = home-manager.lib.homeManagerConfiguration {
          inherit pkgs;
          extraSpecialArgs = { inherit inputs pkgsUnstable; };
          modules = [
            {
              home.username = username;
              home.homeDirectory = homeDirectory;
              home.stateVersion = "26.11";
            }
            ./home.nix
            nix-index-database.homeModules.default
            # optional to also wrap and install comma
            { programs.nix-index-database.comma.enable = true; }
            # agenix.homeManagerModules.default
            # { home.packages = [ agenix.packages.${system}.default ]; }
          ];
        };
      }
    );
}

# environment.systemPackages = [ agenix.packages."${system}".default ];
