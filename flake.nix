{
  outputs = { self, nixpkgs }: {
    nixosModules.default = { lib, config, ... }: with lib; let
      cfg = config.volumes;
    in {
      options.volumes = mkOption {
        type = types.attrsOf (types.attrsOf types.anything);
        default = {};
      };

      config = {
        fileSystems = mkMerge [
          (mkIf (cfg ? fileSystems) cfg.fileSystems)
        ];

        swapDevices =
          mkIf (cfg ? swapDevices)
            (mapAttrsToList (_: v: v) cfg.swapDevices);
      };
    };
  };
}
