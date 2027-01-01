{
  description = "guest's NixOS infrastructure";

  inputs = {
    stable-nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    sopsNix.url = "github:Mic92/sops-nix";
    sopsNix.inputs.nixpkgs.follows = "stable-nixpkgs";

    myNvim.url = "github:TON_USER/nixconfig?dir=packages/nvim";
    myNvim.inputs.nixpkgs.follows = "stable-nixpkgs";
  };

outputs = { self, ... }@inputs:
  let
    lib = inputs.stable-nixpkgs.lib; # just for the genAttrs at the bottom
    pkgs = import inputs.stable-nixpkgs {
      system = "x86_64-linux";
      config.allowUnfree = true;
    };
  in
    {
    nixosConfigurations.default = 
    (lib.nixosSystem {
      system = "x86_64-linux";
      inherit pkgs;

      specialArgs = {
        inherit inputs;
      };

      modules = [
        inputs.sopsNix.nixosModules.sops
        ./common
        ./user.nix
      ];
    });
  };
}
