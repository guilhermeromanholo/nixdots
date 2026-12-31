{ self, inputs, ... }:
{
  flake.modules.maid.tinty = {
    key = "tinty";
    imports = [
      (
        { pkgs, ... }:
        {
          packages = [ pkgs.tinty ];

          file.xdg_config = {
            "tinted-theming/tinty/config.toml".source = ./config.toml;
            "tinted-theming/tinty/wallpaper.sh".source = ./wallpaper.sh;
            "tinted-theming/tinty/assets".source = "${self}/assets";
          };

          file.xdg_data = {
            "tinted-theming/tinty/scheme-repos/schemes".source = inputs.tinted-schemes;
            "tinted-theming/tinty/repos/tinted-kitty".source = inputs.tinted-terminal;
            "tinted-theming/tinty/repos/tinted-helix".source = inputs.tinted-helix;
            "tinted-theming/tinty/repos/umbriel".source = self.lib.buildTintyTemplate {
              inherit pkgs;
              name = "umbriel";
              template = ./templates/umbriel.mustache;
              ext = ".toml";
            };
            "tinted-theming/tinty/repos/noctalia".source = self.lib.buildTintyTemplate {
              inherit pkgs;
              name = "noctalia";
              template = ./templates/noctalia.mustache;
              ext = ".json";
            };
          };

          systemd.services.tinty-init = {
            description = "Initialize Tinty color scheme";
            wantedBy = [ "default.target" ];
            before = [ "graphical-session-pre.target" ];
            path = [
              pkgs.tinty
              pkgs.coreutils
              pkgs.procps
              pkgs.bash
            ];
            serviceConfig = {
              Type = "oneshot";
              RemainAfterExit = true;
            };
            script = "tinty init --verbose";
          };
        }
      )
    ];
  };
}
