{ self, ... }:
{
  flake.modules.nixos.guilherme = { pkgs, ... }: {
    programs.fish.enable = true;

    users.users.guilherme = {
      shell = pkgs.fish;
      isNormalUser = true;
      initialPassword = "password";

      extraGroups = [
        "wheel"
        "networkmanager"
      ];

      maid.imports = [ self.modules.maid.guilherme ];
    };
  };

  flake.modules.maid.guilherme = { pkgs, ... }: {
    imports = with self.modules.maid; [
      fish
      helix
    ];

    packages = with pkgs; [
      git
    ];

    file.home.".gitconfig".text = ''
      [user]
        name=guilhermeromanholo
        mail=89668419+guilhermeromanholo@users.noreply.github.com 
    '';
  };
}
