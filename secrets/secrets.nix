let
  publicKeys = [
    builtins.readFile
    "./publicKey.txt"
  ];
in
{
  # "id_mldsa44_ed25519.age" = {
  #   publicKeys = publicKeys;
  #   armor = true;
  # };
}
