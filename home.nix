#inputs@{
{
  pkgs,
  pkgsUnstable,
  lib,
  config,
  inputs,
  ...
}:
{
  # Assuming that `./modules/` contains files, the below imports all `*.nix` files in that directory.
  imports = lib.pipe (builtins.readDir ./modules) [
    (lib.filterAttrs (name: type: type == "regular" && lib.hasSuffix ".nix" name))
    builtins.attrNames
    (map (fn: ./modules/${fn}))
  ];

  home.backupFileExtension = "bak";
  home.sessionVariables = {
    EDITOR = "code --wait --new-window";
    VISUAL = "code --wait --new-window";
  };
  home.sessionSearchVariables = {
    PATH = [
      "$HOME/bin"
      "$HOME/.bin"
      "$HOME/.local/bin"
      "$HOME/.cargo/bin"
      "$HOME/go/bin"
      "$HOME/.npm/bin"
    ];
  };
  home.keyboard = {
    layout = "gb";
    model = "pc105";
    options = "custom:rwin_menu";
    # variant = "intl";
    # variant = "extd";
    # variant = "";
  };
  home.shell.enableZshIntegration = true;
  targets.genericLinux.enable = true;
  news.display = "silent";

}
