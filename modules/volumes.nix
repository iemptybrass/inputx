{ lib, config, ... }:

with lib;

let
  cfg = config.volumes;
in {
  options.volumes = mkOption {
    type = types.attrsOf types.anything;
    default = {};
    description = "Unified filesystem + swap declarations.";
  };

  config = {
    fileSystems = removeAttrs cfg [ "swapDevices" ];
    swapDevices = mapAttrsToList (_: v: v) (cfg.swapDevices or {});
  };
}
