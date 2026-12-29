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
  };
}
