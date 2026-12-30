{
  pkgsUnstable,
  ...
}:
{
  programs.antigravity-cli = {
    enable = true;
    package = pkgsUnstable.antigravity-cli;
  };

}
