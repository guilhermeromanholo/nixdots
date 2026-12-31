{ inputs, lib, ... }:
{
  options.flake.lib = lib.mkOption {
    type = lib.types.attrsOf lib.types.unspecified;
    default = { };
  };

  config.flake.lib = {
    mkNixos =
      {
        name,
        version,
        system ? "x86_64-linux",
      }:
      inputs.nixpkgs.lib.nixosSystem {
        modules = [
          inputs.self.modules.nixos.${name}
          inputs.nix-maid.nixosModules.default

          { networking.hostName = name; }
          { system.stateVersion = version; }
          { nixpkgs.hostPlatform = system; }
        ];
      };

    buildTintyTemplate =
      {
        pkgs,
        name,
        template,
        ext,
      }:
      pkgs.runCommand "tinty-template-${name}" { nativeBuildInputs = [ pkgs.tinty ]; } ''
        export HOME="$TMPDIR" XDG_CONFIG_HOME="$TMPDIR/.config" XDG_DATA_HOME="$TMPDIR/.local/share"
        mkdir -p "$TMPDIR/data/scheme-repos" "$out/templates"
        ln -s "${inputs.tinted-schemes}" "$TMPDIR/data/scheme-repos/schemes"
        cp "${template}" "$out/templates/default.mustache"
        printf 'default:\n  filename: "themes/{{ scheme-system }}-{{ scheme-slug }}%s"\n  supported-systems: [base16, base24]\n' "${ext}" > "$out/templates/config.yaml"
        tinty -d "$TMPDIR/data" build "$out"
      '';
  };
}
