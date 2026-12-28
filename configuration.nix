{ ... }:

{
  imports = [ 
      ./hardware-configuration.nix
      ./desktop.nix
      ./packages.nix
  ];


  boot.loader = {
    systemd-boot.enable = true;
    efi.canTouchEfiVariables = true;
  };

  swapDevices = [
    {
      device = "/var/lib/swapfile";
      size = 8 * 1024;
    }
  ]; 

  nix = {
    settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];

      max-jobs = 1;
      cores = 4;

      auto-optimise-store = true;

    };

    gc = {
      automatic = true;
      dates = "every day";
      options = "--delete-older-than 7d";
    };
  };


  networking = {
    hostName = "nixos";
    wireless.enable = true;
    networkmanager.enable = true;
  };


  time.timeZone = "Asia/Yekaterinburg";
  i18n.defaultLocale = "en_US.UTF-8";
  console.keyMap = "us";


  users.users.overest = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
  };

  environment = {
    variables = {
      EDITOR = "nvim";
      VISUAL = "nvim";
    };

    shellAliases = {
      update = "nix flake update --flake /home/overest/Configuration";
      rebuild = "sudo nixos-rebuild switch --flake /home/overest/Configuration#overest --max-jobs 1 --cores 4";
      ff = "fastfetch -c examples/13";
    };
  };

programs.bash = {
  promptInit = ''
    PS1='\[\e[1;32m\]\u\[\e[0m\] in \[\e[1;34m\]\w\[\e[0m\] \[\e[1;35m\]❯\[\e[0m\] '
  '';
  blesh.enable = true;
};


  hardware.bluetooth.enable = true;
  
  services.openssh.enable = true;
  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;
  services.gvfs.enable = true;

  system.stateVersion = "26.11";

}

