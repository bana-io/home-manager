#inputs@{
{
  lib,
  config,
  ...
}:
{
  # Assuming that `./modules/` only contains files, the below imports all `*.nix` files in that directory.
  imports = lib.pipe (builtins.readDir ./modules) [
    (lib.filterAttrs (name: type: type == "regular" && lib.hasSuffix ".nix" name))
    builtins.attrNames
    (map (fn: ./modules/${fn}))
  ];

  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  home.username = builtins.getEnv "USER";
  home.homeDirectory = builtins.getEnv "HOME";
  # This value determines the Home Manager release that your
  # configuration is compatible with. This helps avoid breakage
  # when a new Home Manager release introduces backwards
  # incompatible changes.
  #
  # You can update Home Manager without changing this value. See
  # the Home Manager release notes for a list of state version
  # changes in each release.
  home.stateVersion = "26.11";
  # home.backupFileExtension = "bak-${toString builtins.currentTime}";
  home.backupFileExtension = "bak";
  home.file = {
    ".local/bin/ptyxis".source = config.lib.file.mkOutOfStoreSymlink ./bin/linux/ptyxis.sh;
    ".config/ghostty/config.ghostty".source = config.lib.file.mkOutOfStoreSymlink ./dotfiles/.config/ghostty/config.ghostty;
    ".config/ccache/ccache.conf".source = config.lib.file.mkOutOfStoreSymlink ./dotfiles/.config/ccache/ccache.conf;
    ".config/tio/config".source = config.lib.file.mkOutOfStoreSymlink ./dotfiles/.config/tio/config;
    ".tmux.conf".source = config.lib.file.mkOutOfStoreSymlink ./dotfiles/.tmux.conf;
    ".gdbinit".source = config.lib.file.mkOutOfStoreSymlink ./dotfiles/.gdbinit;
    # Will allow us to install global npm packages without sudo and without polluting the Nix store, and also to have a consistent location for npm global packages across different machines. E.g., `npm install --global @openai/codex` will install it to `~/.npm-global/bin`.
    ".npmrc".source = config.lib.file.mkOutOfStoreSymlink ./dotfiles/.npmrc;
    ".ssh/config.d" = {
      recursive = true;
      # source = ./dotfiles/.ssh/config.d;
      source = config.lib.file.mkOutOfStoreSymlink ./dotfiles/.ssh/config.d;
    };

    # Antigravity by Google.
    # # https://antigravity.google/docs/settings/
    # ".gemini/antigravity-cli/settings.json".source = config.lib.file.mkOutOfStoreSymlink ./dotfiles/.gemini/antigravity-cli/settings.json;
    # See: https://antigravity.google/docs/cli/commands/agents/#creating-custom-agents
    # ".gemini/config/agents/code-reviewer.md".source = config.lib.file.mkOutOfStoreSymlink ./dotfiles/.gemini/config/agents/code-reviewer.md;
    # ".gemini/config/agents/tester.md".source = config.lib.file.mkOutOfStoreSymlink ./dotfiles/.gemini/config/agents/tester.md;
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
    variant = "extd";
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
      # emoji = [ "Noto Color Emoji" ];
    };
  };

  programs.home-manager= {
    enable = true;
  };
}
