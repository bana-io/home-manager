#inputs@{
{
  pkgs,
  lib,
  config,
  inputs,
  ...
}:
let
  link = config.lib.file.mkOutOfStoreSymlink;
in
{
  # Assuming that `./modules/` contains files, the below imports all `*.nix` files in that directory.
  imports = lib.pipe (builtins.readDir ./modules) [
    (lib.filterAttrs (name: type: type == "regular" && lib.hasSuffix ".nix" name))
    builtins.attrNames
    (map (fn: ./modules/${fn}))
  ];

  home.username = "mbana";
  home.homeDirectory = "/home/mbana";
  home.stateVersion = "26.11";
  # home.backupFileExtension = "bak.${toString inputs.self.lastModifiedDate}";
  home.backupFileExtension = "bak";
  home.file = {
    ".local/bin/ptyxis".source = link ./dotfiles/bin/linux/ptyxis.sh;
    ".config/ghostty/config.ghostty".source = link ./dotfiles/.config/ghostty/config.ghostty;
    ".config/ccache/ccache.conf".source = link ./dotfiles/.config/ccache/ccache.conf;
    ".config/tio/config".source = link ./dotfiles/.config/tio/config;
    ".config/gh/config.yml".source = link ./dotfiles/.config/gh/config.yml;
    ".config/containers/registries.conf".source = link ./dotfiles/.config/containers/registries.conf;
    ".tmux.conf".source = link ./dotfiles/.tmux.conf;
    ".gdbinit".source = link ./dotfiles/.gdbinit;
    # Will allow us to install global npm packages without sudo and without polluting the Nix store, and also to have a consistent location for npm global packages across different machines. E.g., `npm install --global @openai/codex` will install it to `~/.npm-global/bin`.
    ".npmrc".source = link ./dotfiles/.npmrc;
    # Don't worry, my actual private key is not in this repo. This is just a placeholder for the actual private key that I have on my machine.
    ".ssh/config.d" = {
      recursive = true;
      source = link ./dotfiles/.ssh/config.d;
    };
    # Do not worry, we do actually store the secrets unencrypted in the repository.
    ".ssh/id_mldsa44_ed25519.pub".source = link "./dotfiles/.ssh/id_mldsa44_ed25519.pub";
    ".ssh/id_ed25519.pub".source = link "./dotfiles/.ssh/id_ed25519.pub";
    ".ssh/id_ed25519-mohamed.omar.bana@gmail.com.pub".source = link "./dotfiles/.ssh/id_ed25519-mohamed.omar.bana@gmail.com.pub";
    # ".local/share/atuin/key".source = link ./dotfiles/.local/share/atuin/key;

    # Antigravity by Google.
    # # https://antigravity.google/docs/settings/
    # ".gemini/antigravity-cli/settings.json".source = link ./dotfiles/.gemini/antigravity-cli/settings.json;
    # See: https://antigravity.google/docs/cli/commands/agents/#creating-custom-agents
    # ".gemini/config/agents/code-reviewer.md".source = link ./dotfiles/.gemini/config/agents/code-reviewer.md;
    # ".gemini/config/agents/tester.md".source = link ./dotfiles/.gemini/config/agents/tester.md;
  };
  home.sessionVariables = {
    EDITOR = "code --wait --new-window";
    VISUAL = "code --wait --new-window";
  };
  home.sessionPath = [
    "$HOME/bin"
    "$HOME/.bin"
    "$HOME/.local/bin"
    "$HOME/.cargo/bin"
    "$HOME/go/bin"
    "$HOME/.npm-global/bin"
  ];
  home.keyboard = {
    enable = true;
    layout = "gb";
    # $ localectl list-x11-keymap-variants gb
    # variant = "intl";
    # variant = "extd";
    model = "pc105";
    options = [
      "terminate:ctrl_alt_bksp"
    ];
  };

  targets.genericLinux.enable = true;

  xdg = {
    enable = true;
    mime.enable = true;
  };

  fonts.fontconfig = {
    enable = true;
    antialiasing = true;
    hinting = "slight";
    subpixelRendering = "rgb";
    defaultFonts = {
      monospace = [ "Iosevka" ];
      # serif = [ "Libertinus Serif" ];
      sansSerif = [ "Hanken Grotesk" ];
    };
  };

  gtk = {
    enable = true;
  };

  programs.home-manager = {
    enable = true;
  };
}
