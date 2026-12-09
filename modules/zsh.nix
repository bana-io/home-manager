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
    setOptions = [
      "EXTENDED_GLOB"
    ];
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
}
