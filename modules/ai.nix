{
  pkgs,
  pkgsUnstable,
  ...
}:
let
in
{
  programs.antigravity-cli = {
    enable = true;
    package = pkgsUnstable.antigravity-cli;
  };

}
