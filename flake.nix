{
  description = "CatNiko's NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    nix-gaming.url = "github:fufexan/nix-gaming";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs, nix-gaming, ... }@inputs: {
    nixosConfigurations.solstice = nixpkgs.lib.nixosSystem {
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
