{
  lib,
  guiEnabled,
  ...
}:
let
  configDir = ../config;

  guiFile = {
    ".cache/noctalia/wallpapers.json".source = "${configDir}/noctalia/wallpapers.json";
    ".config/solaar/rules.yaml".source = "${configDir}/solaar/rules.yaml";
    ".config/wallpapers".source = "${configDir}/wallpapers";
  };

  defaultFile = {
    ".config/containers/containers.conf".source = "${configDir}/containers/containers.conf";
  };
in
{
  home.file = defaultFile // lib.optionalAttrs guiEnabled guiFile;
}
