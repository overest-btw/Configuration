{
  description = "overest nixos configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    umbriel.url = "github:noctalia-dev/umbriel";

    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    freesmlauncher.url = "github:FreesmTeam/FreesmLauncher";

    helium-browser.url = "github:schembriaiden/helium-browser-nix-flake";
  };

  outputs = inputs@{ nixpkgs, ... }: {
    nixosConfigurations.overest = nixpkgs.lib.nixosSystem {
      system = "aarch64-linux";

      specialArgs = { inherit inputs; };

      modules = [
        ./configuration.nix
      ];
    };
  };
}
