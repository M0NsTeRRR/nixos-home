{
  pkgs-unstable,
  config,
  lib,
  ...
}:
{
  config = lib.mkIf config.mySystem.solaar.enable {
    programs.solaar = {
      enable = true;
      package = pkgs-unstable.solaar;
    };
  };
}
