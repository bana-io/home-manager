{
  pkgs,
  pkgsUnstable,
  ...
}:
let
in
{
  programs.home-manager = {
    enable = true;
  };

  # Not too sure about this, I might remove it in the future.
  programs.nix-index.enable = true;
  programs.nix-index.enableZshIntegration = true;
  programs.nh.enable = true;

  programs.element-desktop.enable = true;
  programs.firefox.enable = true;
  programs.ripgrep-all.enable = true;
  programs.thunderbird.enable = true;
  programs.uv.enable = true;
  programs.bun.enable = true;
  programs.npm = {
    enable = true;
    settings = {
      color = true;
      prefix = "\${HOME}/.npm";
    };
  };
  programs.pnpm.enable = true;
  programs.awscli.enable = true;

  programs.micro.settings = {
    mouse = true;
    softwrap = true;
    # autosu = true;
    mkparents = true;
  };
}
