{
  description = "`home-manager` configuration for `mbana` targeting multiple architectures";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    flake-utils.url = "github:numtide/flake-utils";
    treefmt-nix.url = "github:numtide/treefmt-nix";

    nixgl.url = "github:nix-community/nixGL";
    hyprland.url = "github:hyprwm/Hyprland";
    hyprland-plugins = {
      url = "github:hyprwm/hyprland-plugins";
      inputs.hyprland.follows = "hyprland";
    };
    hyprland-contrib = {
      url = "github:hyprwm/contrib";
      inputs.nixpkgs.follows = "hyprland/nixpkgs";
    };

    agenix.url = "github:ryantm/agenix";
    agenix.inputs.nixpkgs.follows = "nixpkgs";
  };

  # nixConfig = {
  #   substituters = [ "https://hyprland.cachix.org" ];
  #   trusted-substituters = [ "https://hyprland.cachix.org" ];
  #   trusted-public-keys = [ "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc=" ];
  #   # Required so non-root users are allowed to use the above substituter/keys.
  #   # Use @wheel for all sudo users, or list your username explicitly.
  #   trusted-users = [
  #     "root"
  #     "@wheel"
  #   ];
  # };
  # nixConfig = {
  #   auto-optimise-store = true;
  #   experimental-features = [ "nix-command" "flakes" ];
  #   substituters = [
  #     # "https://cachix.org"
  #     "https://nix-community.cachix.org"
  #     "https://hyprland.cachix.org"
  #     "https://ghostty.cachix.org"
  #   ];
  #   trusted-public-keys = [
  #     # "nixpkgs.cachix.org-1:q91R6hxbwFvDqTSDKwDAV4T5PxqXGxswD8vhONFMeOE="
  #     "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
  #     "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="
  #     "ghostty.cachix.org-1:QB389yTa6gTyneehvqG58y0WnHjQOqgnA+wBnpWWxns="
  #   ];
  #   trusted-users = [
  #     "root"
  #     "@wheel"
  #   ];
  # };

  outputs =
    inputs@{
      self,
      nixpkgs,
      nixpkgs-unstable,
      treefmt-nix,
      home-manager,
      flake-utils,
      nix-index-database,
      nixgl,
      agenix,
      ...
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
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
        legacyPackages.homeConfigurations."mbana" = home-manager.lib.homeManagerConfiguration {
          inherit pkgs;
          extraSpecialArgs = {
            inherit inputs pkgsUnstable;
          };

          modules = [
            ./home.nix
            agenix.homeManagerModules.default
            { home.packages = [ agenix.packages.${system}.default ]; }
            nix-index-database.homeModules.default
            # optional to also wrap and install comma
            { programs.nix-index-database.comma.enable = true; }
          ];
        };
      }
    );
}

# environment.systemPackages = [ agenix.packages."${system}".default ];
