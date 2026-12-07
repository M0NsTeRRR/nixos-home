{
  pkgs,
  config,
  lib,
  ...
}:
{
  config = lib.mkIf config.mySystem.game.enable {
    environment.systemPackages = with pkgs; [
      steam-run
      protonup-ng
      goverlay # monitoring FPS, temperatures, CPU/GPU load and more
      epic-games-launcher
      heroic # gog games
    ];

    programs = {
      steam = {
        enable = true;
        remotePlay.openFirewall = true;
        gamescopeSession.enable = true;
      };
      gamemode.enable = true;
    };
  };
}
