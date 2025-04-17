{ config, lib, pkgs, ... }:

{
  programs.tmux = {
    enable = true;
    sensibleOnTop = true;
    terminal = "tmux-256color";
    keyMode = "vi";
    clock24 = true;

    plugins = with pkgs; [
      {
        plugin = tmuxPlugins.catppuccin;
        extraConfig = ''
          set -ogq @catppuccin_flavor "macchiato" # latte | frappe | macchiato | mocha
        '';
      }
      {
        plugin = tmuxPlugins.battery;
        extraConfig = '' '';
      }
      {
        plugin = tmuxPlugins.mkTmuxPlugin {
          pluginName = "pomodoro";
          version = "git-f1b76b7";
          src = fetchFromGitHub {
            owner = "olimorris";
            repo = "tmux-pomodoro-plus";
            rev = "f1b76b7";
            sha256 = "sha256-pWnfq2yAy9PkXatxto9eRPczoyrNEpA6l9683Q0gWQA=";
          };
        };
        extraConfig = ''
          set -g @pomodoro_on "#[fg=$text_red]🍅 "
          set -g @pomodoro_complete "#[fg=$text_green]🍅 "
          set -g @pomodoro_pause "#[fg=$color_yellow]🍅 "
          set -g @pomodoro_prompt_break "#[fg=$color_green]🕤 ? "
          set -g @pomodoro_prompt_pomodoro "#[fg=$color_gray]🕤 ? "
        '';
      }
    ];

    extraConfig = ''
      ${builtins.readFile ./ux.tmux.conf}

      set -gas terminal-overrides '*:Tc' # true color support
      set -gas terminal-overrides '*:RGB' # true color support

      # enable undercurl: https://ryantravitz.com/blog/2023-02-18-pull-of-the-undercurl/
      set -as terminal-overrides ',*:Smulx=\E[4::%p1%dm'  # undercurl support
      set -as terminal-overrides ',*:Setulc=\E[58::2::%p1%{65536}%/%d::%p1%{256}%/%{255}%&%d::%p1%{255}%&%d%;m'  # underscore colours - needs tmux-3.0

      # run the plugin script again, otherwise the status bar doesn't look right...
      ### run-shell ${pkgs.tmuxPlugins.battery}/share/tmux-plugins/battery/battery.tmux
      ### run-shell /nix/store/qf2kjkjj2nlix5r7s3ihpn72fpwak60p-tmuxplugin-pomodoro-git-f1b76b7/share/tmux-plugins/pomodoro/pomodoro.tmux
    '';
  };
}


