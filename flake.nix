{
  description = "Home Manager configuration of tuxi";

  inputs = {
    # Specify the source of Home Manager and Nixpkgs.
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    quickshell = {
         url = "git+https://git.outfoxxed.me/outfoxxed/quickshell";
         inputs.nixpkgs.follows = "nixpkgs";
      };
    hyprland = {
      url = "github:hyprwm/Hyprland";
    };
    spicetify-nix.url = "github:Gerg-L/spicetify-nix";
    };
  };

  outputs = { nixpkgs, home-manager, hyprland, nix-colors, ... }@inputs:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
     homeConfigurations."tuxi" = home-manager.lib.homeManagerConfiguration {
       inherit pkgs;

       modules = [{
       }
       ./home.nix];

       extraSpecialArgs = { inherit nix-colors; inherit inputs; };
     };
    };
}
