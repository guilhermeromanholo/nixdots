{
  flake.modules.nixos.guilherme = {
    users.users.guilherme = {
      isNormalUser = true;
      extraGroups = [ "wheel" ];
      initialPassword = "password";
    };
  };
}
