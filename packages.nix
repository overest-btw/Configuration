{ config, pkgs, lib, inputs, ... }:

{
  nixpkgs.config.allowUnfreePredicate = pkg:
    builtins.elem (lib.getName pkg) [
      "vscode"
      "obsidian"
    ];

  environment.systemPackages = with pkgs; [
    # utils
    fastfetch
    btop
    git
    curl
    wget
    tree
    unzip
    yazi

    # veiwers
    mpv
    imv
    zathura

    # code editors
    vim
    neovim
    vscode

    # programs
    alacritty
    obsidian
    telegram-desktop
    anki
    obs-studio
    kdePackages.dolphin
    inputs.freesmlauncher.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.helium-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  programs = {
    throne = {
      enable = true;
      tunMode.enable = true;
    };
  };



  # users.users.overest.packages = with pkgs; [
  #   package
  # ];

}
