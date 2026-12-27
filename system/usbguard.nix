{ config, lib, ... }:
let
  cfg = config.mySystem.usbguard;
in
{
  config = lib.mkIf cfg.enable {
    services.usbguard = {
      inherit (cfg) enable;
      inherit (cfg) rules;
    };
  };
}
