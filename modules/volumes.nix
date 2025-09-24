{ lib, config, ... }:

with lib;

let
  cfg = config.volumes;
in {
  options.volumes = mkOption {
    type = types.submodule {
      options = {
        fileSystems = mkOption {
          type = types.attrsOf (types.attrsOf types.anything);
          default = {};
        };
        swapDevices = mkOption {
          type = types.attrsOf (types.attrsOf types.anything);
          default = {};
        };
      };
    };
    default = {};
  };

  config = {
    fileSystems = cfg.fileSystems;
    swapDevices = mapAttrsToList (_: v: v) cfg.swapDevices;
  };
}
