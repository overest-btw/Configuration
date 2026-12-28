{ inputs, pkgs, ... }:

{
  imports = [
    inputs.umbriel.nixosModules.default
    inputs.noctalia.nixosModules.default
  ];
 
  
  programs = {
    noctalia.enable = true;
    umbriel.enable = true;
  };

  security = {
    polkit.enable = true;
    rtkit.enable = true;
  };

  services = {
    displayManager.ly.enable = true;

    pipewire = {
      enable = true;
  
      alsa.enable = true;
      pulse.enable = true;
      wireplumber.enable = true;
    };
  };

  fonts.packages = with pkgs; [
    nerd-fonts.go-mono
    font-awesome
  ];

}
  


