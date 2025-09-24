{ lib, config, ... }:

with lib;

let
  cfg = config.volumes;
in {
  options.volumes = mkOption {
    type = types.attrsOf types.anything;
    default = {};
  };

  config = {
    fileSystems = removeAttrs cfg.fileSystems [ "swapDevices" ];
    swapDevices = mapAttrsToList (_: v: v) (cfg.swapDevices or {});
  };
}
