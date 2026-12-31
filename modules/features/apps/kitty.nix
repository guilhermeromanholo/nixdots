{
  flake.modules.maid.kitty = { pkgs, ... }: {
    packages = with pkgs; [
      kitty
    ];

    file.xdg_config."kitty/kitty.conf".text = ''
      cursor_trail 3
      cursor_trail_decay 0.1 0.4

      enable_audio_bell no
      confirm_os_window_close 0

      globinclude colors.conf
    '';
  };
}
