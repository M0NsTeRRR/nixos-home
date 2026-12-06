{
  pkgs,
  lib,
  guiEnabled,
  ...
}:
let

  guiScripts = [
    (pkgs.writeShellApplication {
      name = "discord-mute";
      runtimeInputs = with pkgs; [
        pipewire
        wireplumber
        jq
      ];
      text = builtins.readFile ../script/discord-mute.sh;
    })
  ];
in
{
  home.packages = [ ] ++ lib.optionals guiEnabled guiScripts;
}
