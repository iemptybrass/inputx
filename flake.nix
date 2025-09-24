{

  outputs = { self, nixpkgs }: {
    nixosModules.default = ./modules/default.nix;
  };
}




