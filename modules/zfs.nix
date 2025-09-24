{ lib, config, ... }:

with lib;

{
  options.zfs = mkOption {
    type = types.attrsOf types.anything;
    default = {};
  };

  config = {
    boot.zfs = config.zfs;
    services.zfs = config.zfs;
  };
}
