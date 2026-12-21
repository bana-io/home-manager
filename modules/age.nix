{
  lib,
  config,
  pkgs,
  ...
}:
{
  # age.enable = true;
  # age.verbosity = "detailed";
  # # age.ageBin = "PATH=$PATH:${lib.makeBinPath [ pkgs.age-plugin-yubikey ]} ${pkgs.age}/bin/age";

  # age.secrets = {
  #   # # key = {
  #   # #   enable = true;
  #   # #   file = ../secrets/key.age;
  #   # # };
  #   # id_mldsa44_ed25519 = {
  #   #   enable = true;
  #   #   file = ../secrets/id_mldsa44_ed25519.age;
  #   #   path = "${config.programs.zsh.dotDir}/.home-manager/id_mldsa44_ed25519";
  #   #   # path = "${config.home.homeDirectory}/.ssh/id_mldsa44_ed25519";
  #   # };
  # };
}
