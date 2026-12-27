{ config, pkgs, openspec, nix-claude-code, dotfiles, ... }:

let
  link = path:
    config.lib.file.mkOutOfStoreSymlink
      "${dotfiles}/${path}";
in
{
  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "26.05"; # Please read the comment before changing.

  home.packages = with pkgs; [
    # 開発環境
    devbox
    direnv
    gh

    # AI
    codex
    openspec.packages.${pkgs.stdenv.hostPlatform.system}.default

    # Shell
    sheldon

    # Utility
    jq
    ripgrep
    tmux
  ];

  home.file = {
    ".zshrc".source = link "zsh/.zshrc";
    ".p10k.zsh".source = link "zsh/.p10k.zsh";
  };

  xdg.configFile = {
    "sheldon/plugins.toml".source = link "zsh/plugins.toml";
    "direnv/direnv.toml".source = link "zsh/direnv.toml";

    "zsh/rc/completion.zsh".source = link "zsh/rc/completion.zsh";
    "zsh/rc/misc.zsh".source = link "zsh/rc/misc.zsh";
    "zsh/rc/prompt.zsh".source = link "zsh/rc/prompt.zsh";
    "zsh/rc/alias.zsh".source = link "zsh/rc/alias.zsh";
    "zsh/rc/functions.zsh".source = link "zsh/rc/functions.zsh";
    "zsh/palette/iceberg.zsh".source = link "zsh/palette/iceberg.zsh";
  };

  home.sessionVariables = {
    # EDITOR = "emacs";
  };

  programs.claude-code = {
    enable = true;
    package =
      nix-claude-code.packages.${pkgs.stdenv.hostPlatform.system}.default;
  };

  programs.home-manager.enable = true;
}
