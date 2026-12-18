#inputs@{
{
  pkgs,
  lib,
  config,
  inputs,
  ...
}:
let
  mkOutOfStoreSymlink = config.lib.file.mkOutOfStoreSymlink;
in
{
  # Assuming that `./modules/` contains files, the below imports all `*.nix` files in that directory.
  imports = lib.pipe (builtins.readDir ./modules) [
    (lib.filterAttrs (name: type: type == "regular" && lib.hasSuffix ".nix" name))
    builtins.attrNames
    (map (fn: ./modules/${fn}))
  ];

  home.username = "mbana";
  home.homeDirectory = "/home/mbana";
  home.stateVersion = "26.11";
  # home.backupFileExtension = "bak.${toString inputs.self.lastModifiedDate}";
  home.backupFileExtension = "bak";
  home.sessionVariables = {
    EDITOR = "code --wait --new-window";
    VISUAL = "code --wait --new-window";
  };
  home.sessionPath = [
    "$HOME/bin"
    "$HOME/.bin"
    "$HOME/.local/bin"
    "$HOME/.cargo/bin"
    "$HOME/go/bin"
    "$HOME/.npm-global/bin"
  ];

  targets.genericLinux.enable = true;

  programs.home-manager = {
    enable = true;
  };
}
