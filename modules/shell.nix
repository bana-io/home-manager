{
  lib,
  config,
  pkgs,
  ...
}:
{
  programs.zsh = {
    # dotDir = "${config.home.homeDirectory}"; # "${config.home.homeDirectory}/.config/zsh";
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    historySubstringSearch.enable = true;
    syntaxHighlighting.enable = true;
    # fastSyntaxHighlighting = {
    #   enable = true;
    # };
    shellAliases = {
      # copy = "xclip -selection clipboard";
      # paste = "xclip -o -selection clipboard";
      copy = "wl-copy --type 'text/plain;charset=utf-8'";

      # TODO: Remove these.
      #sudoroot = "sudo --preserve-env=\"$(env|cut -f1 -d=|tr '\n' ,)\" env ";
      #suroot = "sudo --preserve-env=\"$(env|cut -f1 -d=|tr '\n' ,)\" su --preserve-environment";

      ip = "ip --color";
      ls = "ls --color=auto";
      ll = "ls -alh --color=auto -t";
      eza = "eza --group-directories-first --sort modified --icons --hyperlink --octal-permissions --long  --reverse --show-symlinks --time-style=long-iso";
      grep = "grep --color=auto";
      fd = "fd --no-ignore-vcs --hidden --no-ignore --absolute-path --exclude /proc --exclude /sys";
      rg = "rg --no-ignore-vcs --hidden --pcre2 --glob '!{/proc,/sys}'";

      # Navigation
      ".." = "cd ..";
      "...." = "cd ../..";
      "........" = "cd ../../..";

      # Misc.
      mkdir = "mkdir -pv";
      cp = "cp -v";
      mv = "mv -v";
      rm = "rm -vi";

      # Dev aliases
      dev-dir = "cd ~/dev/github/bana-io/";
    };
    history = {
      append = true;
      expireDuplicatesFirst = true;
      findNoDups = true;
      ignoreAllDups = true;
      ignoreSpace = true;
      saveNoDups = true;

      # path = "${config.programs.zsh.dotDir}/.zsh_history";
      path = "${config.home.homeDirectory}/.zsh_history";
      save = 1000000000;

      share = false;
      size = 1000000000;
    };
    initContent = ''
      [ -f "''${HOME}/.cargo/env" ] && . "''${HOME}/.cargo/env"
      # TODO: Remove below.
      # [ -f "''${HOME}/.atuin/bin/env" ] && . "''${HOME}/.atuin/bin/env"
      export CC="ccache gcc"
      export CXX="ccache g++"
      export SSLKEYLOGFILE="''${HOME}/linux/ssl/ssl-key-log-file.log"
      # Taken from https://fedoraproject.org/wiki/Debuginfod:
      export DEBUGINFOD_PROGRESS=1
      export DEBUGINFOD_VERBOSE=1

      # Move ~/.nix-profile/bin to the end of PATH
      path=(''${path:#''${HOME}/.nix-profile/bin} "''${HOME}/.nix-profile/bin")
    '';
    # initContent = ''
    #   source ${pkgs.nix-index}/etc/profile.d/command-not-found.sh
    # '';
    sessionVariables = {
      EDITOR = "code --wait --new-window";
      VISUAL = "code --wait --new-window";
    };
    # profileExtra = lib.optionalString (config.home.sessionPath != [ ]) ''
    #   export PATH="$PATH''${PATH:+:}${lib.concatStringsSep ":" config.home.sessionPath}"
    # '';
  };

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
      # custom.local_ipv4 = {
      #   command = ''
      #     ipv4_address=''$(hostname -I | awk '{print ''$1}')
      #     hostname_hash="$(echo "''$HOSTNAME" | md5sum | awk '{print ''$1}')"
      #     colors=( 1 2 3 4 5 6 7 )
      #     # Convert into a positive integer.
      #     color_index=''$(( 0x''$hostname_hash % ''${#colors[@]} ))
      #     if [[ ''$color_index -lt 0 ]]; then
      #       color_index=''$(( -''$color_index ))
      #     fi
      #     color=''${colors[''$color_index]}
      #     printf '\033[38;5;%sm%s\033[0m' "$color" "$ipv4_address"
      #   '';
      #   shell = [
      #     "bash"
      #     "--noprofile"
      #     "--norc"
      #   ];
      #   when = true;
      #   unsafe_no_escape = true;
      #   format = "[$output](bold)";
      #   # format = "[$output](bold bg:white)";
      #   # format = "\$all\@[$output](bold)\$directory";
      # };
      # format = "$all $fill \${custom.local_ipv4} $line_break$character";
      # # format = "$all\${custom.local_ipv4} $directory$status$character";
    };
  };

  programs.atuin = {
    enable = true;
    # package = pkgsUnstable.atuin;
    enableZshIntegration = true;
    flags = [ "--disable-up-arrow" ]; # or --disable-ctrl-r
    settings = {
      dialect = "uk";
      auto_sync = true;
      sync_frequency = "0";
      # search_mode = "daemon-fuzzy";
      "output" = {
        enabled = true;
        max_output_size = "128MB";
        max_disk_usage = "unlimited";
        "sync" = true;
      };
      "daemon" = {
        enabled = true;
        autostart = true;
        sync_frequency = "0";
      };
      "pty_proxy" = {
        enabled = true;
      };
      ai = {
        enabled = true;
        model = "meta.llama-3.3-70b-instruct";
        endpoint = "http://oci.bana.io:8080";
      };
      ai.opening = {
        send_cwd = true;
        send_last_command = true;
      };
    };
    daemon = {
      enable = true;
      logLevel = "debug";
    };
  };

  programs.ghostty = {
    enable = true;
    enableZshIntegration = true;
    installVimSyntax = true;
    package = pkgs.ghostty;
  };
}
