{
  lib,
  config,
  pkgs,
  pkgsUnstable,
  ...
}:
{
  programs.atuin = {
    enable = true;
    package = pkgsUnstable.atuin;
    enableZshIntegration = true;
    flags = [ "--disable-up-arrow" ]; # or --disable-ctrl-r
    settings = {
      dialect = "uk";
      auto_sync = true;
      sync_frequency = "1s";
      # search_mode = "daemon-fuzzy";
      output = {
        enabled = true;
        max_output_size = "128MB";
        max_disk_usage = "unlimited";
        sync = true;
      };
      daemon = {
        enabled = true;
        autostart = true;
        sync_frequency = "1s";
      };
      pty_proxy = {
        enabled = true;
      };
      # # ai = {
      # #   enabled = true;
      # #   model = "meta.llama-3.3-70b-instruct";
      # #   endpoint = "http://oci.bana.io:8080";
      # # };
      # ai.opening = {
      #   send_cwd = true;
      #   send_last_command = true;
      # };
    };
    daemon = {
      enable = true;
      logLevel = "debug";
    };
  };
}
