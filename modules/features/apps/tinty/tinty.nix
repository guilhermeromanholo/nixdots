{ self, inputs, ... }:
{
  flake.modules.nixos.tinty = {
    maid.sharedModules = [ self.modules.maid.tinty ];
  };

  flake.modules.maid.tinty =
    { pkgs, ... }:
    let
      buildTemplate =
        name: template: ext:
        pkgs.runCommand "tinty-template-${name}" { nativeBuildInputs = [ pkgs.tinty ]; } ''
          export HOME="$TMPDIR" XDG_CONFIG_HOME="$TMPDIR/.config" XDG_DATA_HOME="$TMPDIR/.local/share"
          mkdir -p "$TMPDIR/data/scheme-repos" "$out/templates"
          ln -s "${inputs.tinted-schemes}" "$TMPDIR/data/scheme-repos/schemes"
          cp "${template}" "$out/templates/default.mustache"
          printf 'default:\n  filename: "themes/{{ scheme-system }}-{{ scheme-slug }}%s"\n  supported-systems: [base16, base24]\n' "${ext}" > "$out/templates/config.yaml"
          tinty -d "$TMPDIR/data" build "$out"
        '';
    in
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
        "tinted-theming/tinty/repos/umbriel".source = buildTemplate "umbriel" ./umbriel.mustache ".toml";
        "tinted-theming/tinty/repos/noctalia".source = buildTemplate "noctalia" ./noctalia.mustache ".json";
      };

      systemd.services.tinty-init = {
        description = "Initialize Tinty color scheme";
        wantedBy = [ "default.target" ];
        after = [ "maid-activation.service" ];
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
    };
}
