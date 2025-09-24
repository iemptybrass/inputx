{ lib, config, ... }:

with lib;

{
  options.zfs = mkOption {
    type = types.attrsOf types.anything;
    default = {};
  };

  config = {
    boot.zfs = lib.mkIf (config ? zfs) config.zfs;
    services.zfs = lib.mkIf (config ? zfs) config.zfs;
  };
}
