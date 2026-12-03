{
  description = "CatNiko's NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    nix-gaming.url = "github:fufexan/nix-gaming";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    
      noctalia = {
    url = "github:noctalia-dev/noctalia";
    inputs.nixpkgs.follows = "nixpkgs";
    };

    hyprmod = {
      url = "github:BlueManCZ/hyprmod";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
  };

  outputs = { self, nixpkgs, nix-gaming, ... }@inputs: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      specialArgs = {
        inherit inputs;
      };

      modules = [
        nix-gaming.nixosModules.pipewireLowLatency   
        ./configuration.nix
      ];
    };
  }; 
}
