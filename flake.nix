{
  outputs = { self, nixpkgs }: {
    nixosModules.default = {
      ./modules
    };
  };
}

