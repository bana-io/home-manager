{
  lib,
  config,
  pkgs,
  ...
}:
{
  programs.starship = {
    enable = true;
    enableZshIntegration = true;
    settings = {
      scan_timeout = 6000;
      ## "$schema" = "https://starship.rs/config-schema.json";
      ##
      # add_newline = false;
      # line_break = {
      #   disabled = true;
      # };
      # status = {
      #   disabled = false;
      #   map_symbol = true;
      # };
      # cmd_duration = {
      #   # One minute
      #   min_time = 32000;
      #   show_notifications = true;
      # };
      localip = {
        ssh_only = true;
        format = "@[$localipv4](bold red)";
        # Use `${custom.local_ipv4}` instead, when this is disabled.
        disabled = true;
      };
      username = {
        disabled = false;
        show_always = true;
      };
      hostname = {
        disabled = false;
        ssh_only = false;
      };
      directory = {
        truncate_to_repo = false;
        truncation_length = 0;
      };
      character = {
        success_symbol = "[\\$](bold green)";
        error_symbol = "[\\$](bold red)";
      };
      fill = {
        symbol = " ";
        # style = 'bold green';
      };
    };
  };
}
