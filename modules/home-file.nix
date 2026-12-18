{
  config,
  ...
}:
let
  mkOutOfStoreSymlink = config.lib.file.mkOutOfStoreSymlink;
in
{
  home.file = {
    ".local/bin/ptyxis".source =
      mkOutOfStoreSymlink "${config.xdg.configHome}/home-manager/dotfiles/bin/linux/ptyxis.sh";
    ".config/ghostty/config.ghostty".source =
      mkOutOfStoreSymlink "${config.xdg.configHome}/home-manager/dotfiles/.config/ghostty/config.ghostty";
    ".config/ccache/ccache.conf".source =
      mkOutOfStoreSymlink "${config.xdg.configHome}/home-manager/dotfiles/.config/ccache/ccache.conf";
    ".config/tio/config".source =
      mkOutOfStoreSymlink "${config.xdg.configHome}/home-manager/dotfiles/.config/tio/config";
    ".config/gh/config.yml".source =
      mkOutOfStoreSymlink "${config.xdg.configHome}/home-manager/dotfiles/.config/gh/config.yml";
    ".config/containers/registries.conf".source =
      mkOutOfStoreSymlink "${config.xdg.configHome}/home-manager/dotfiles/.config/containers/registries.conf";
    ".tmux.conf".source =
      mkOutOfStoreSymlink "${config.xdg.configHome}/home-manager/dotfiles/.tmux.conf";
    ".gdbinit".source = mkOutOfStoreSymlink "${config.xdg.configHome}/home-manager/dotfiles/.gdbinit";
    # Will allow us to install global npm packages without sudo and without polluting the Nix store.
    ".npmrc".source = mkOutOfStoreSymlink "${config.xdg.configHome}/home-manager/dotfiles/.npmrc";

    ".ssh/config.d" = {
      recursive = true;
      source = mkOutOfStoreSymlink "${config.xdg.configHome}/home-manager/dotfiles/.ssh/config.d";
    };
    ".ssh/id_mldsa44_ed25519.pub".source =
      mkOutOfStoreSymlink "${config.xdg.configHome}/home-manager/dotfiles/.ssh/id_mldsa44_ed25519.pub";
    ".ssh/id_ed25519.pub".source =
      mkOutOfStoreSymlink "${config.xdg.configHome}/home-manager/dotfiles/.ssh/id_ed25519.pub";
    ".ssh/id_ed25519-mohamed.omar.bana@gmail.com.pub".source =
      mkOutOfStoreSymlink "${config.xdg.configHome}/home-manager/dotfiles/.ssh/id_ed25519-mohamed.omar.bana@gmail.com.pub";
    # Don't worry, my actual private key is not in this repo.
    # ".local/share/atuin/key".source = mkOutOfStoreSymlink "${config.xdg.configHome}/home-manager/dotfiles/.local/share/atuin/key";

    # Antigravity by Google.
    # # https://antigravity.google/docs/settings/
    # ".gemini/antigravity-cli/settings.json".source = mkOutOfStoreSymlink "${config.xdg.configHome}/home-manager/dotfiles/.gemini/antigravity-cli/settings.json";
    # See: https://antigravity.google/docs/cli/commands/agents/#creating-custom-agents
    # ".gemini/config/agents/code-reviewer.md".source = mkOutOfStoreSymlink "${config.xdg.configHome}/home-manager/dotfiles/.gemini/config/agents/code-reviewer.md";
    # ".gemini/config/agents/tester.md".source = mkOutOfStoreSymlink "${config.xdg.configHome}/home-manager/dotfiles/.gemini/config/agents/tester.md";
  };
}
