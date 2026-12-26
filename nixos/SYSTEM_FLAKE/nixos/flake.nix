{
  description = "NixOS Flake Configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
    deb_mirror.url = "github:aravindhv10/deb_mirror";
    mitos.url = "github:mitos-editor/mitos";
    thorium.url = "github:Rishabh5321/custom-packages-flake";
    # helixgit.url = "github:helix-editor/helix";
  };

  outputs = {
    self,
    nixpkgs,
    nixpkgs-unstable,
    ...
  } @ inputs: let
    system = "x86_64-linux";
    unstable = import nixpkgs-unstable {
      inherit system;
      config.allowUnfree = true;
    };
  in {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      inherit system;
      specialArgs = {inherit inputs unstable;};
      modules = [
        ./configuration.nix
      ];
    };
  };
}
