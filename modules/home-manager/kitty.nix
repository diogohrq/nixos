{
  programs.kitty = {
    enable = true;
    enableGitIntegration = true;
    shellIntegration.enableBashIntegration = true;
    font = {
      name = "JetBrains Mono Light";
      size = 10;
    };
    themeFile = "kanagawa";
    settings = {
      window_padding_width = 5;
      placement_strategy = "top-left";
      single_window_padding_width = -1;
      enable_audio_bell = "no";
      confirm_os_window_close = 0;
      hide_window_decorations = "titlebar-only";
    };
    keybindings = {
      "kitty_mod+h" = "no_op";
      "kitty_mod+j" = "no_op";
      "kitty_mod+k" = "no_op";
      "kitty_mod+l" = "no_op";
    };
  };
}
