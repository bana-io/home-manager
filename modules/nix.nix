{
  pkgs,
  ...
}:
{
  nix = {
    package = pkgs.nix;
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
        "pipe-operators"
      ];
      cores = 16;
      http-connections = 512;
      http3 = true;
      keep-going = true;
      # Does not seem to work.
      # pre-build-hook = "";
    };
    extraOptions = ''
      experimental-features = nix-command flakes pipe-operators
    '';
  };
}
