{ inputs, outputs, lib, config, pkgs, ... }:
let
  USERNAME = "squall";
in
{
  imports = [
    ./tmux/tmux.nix
    ./zsh/zsh.nix
  ];

  nixpkgs = {
    config = {
      allowUnfree = true;
      allowUnfreePredicate = (_: true);
    };
  };

  programs.home-manager.enable = true;
  fonts.fontconfig.enable = true;
  home = {
    username = "${USERNAME}";
    homeDirectory = "/home/${USERNAME}";
    stateVersion = "24.11";

    sessionVariables = {
      PAGER = "less";
      EDITOR = "nvim";
      VISUAL = "nvim";
    };

    packages = with pkgs; [
      less
      neovim
      nerd-fonts.fira-code
      tree
    ];

    file = {
      "init.vim" = {
        target = ".config/nvim/init.vim";
	      text = '' ${builtins.readFile ./init.vim} '';
      };
    };
  };

  # programs = { }; # tmux & zsh are in the imports block above 

  systemd.user.startServices = "sd-switch";
}
