{
  description = "NixOS MangoWM + Noctalia Shell";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    mango = {
      url = "github:mangowm/mango";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia-greeter = {
      url = "github:noctalia-dev/noctalia-greeter";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, mango, noctalia, noctalia-greeter, ... }: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      modules = [
        ./configuration.nix
        mango.nixosModules.mango
        noctalia.nixosModules.default
        noctalia-greeter.nixosModules.default
        {
          services.displayManager.noctalia-greeter = {
            enable = true;
            settings.keyboard.layout = "br";
          };
        }
      ];
    };
  };
}

