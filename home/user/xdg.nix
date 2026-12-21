{
  inputs,
  pkgs,
  ...
}:
let
  browser = "firefox.desktop";
  editor = "vscode.desktop";
  telegram = "org.telegram.desktop.desktop";
  image = "imv.desktop";
in
{
  xdg = {
    autostart.enable = true;
    configFile."mimeapps.list".force = true;
    mimeApps = {
      enable = true;
      defaultApplications = {
        "application/pdf" = browser;
        "text/html" = browser;
        "text/xml" = browser;
        "x-scheme-handler/http" = browser;
        "x-scheme-handler/https" = browser;
        "x-scheme-handler/unknown" = browser;

        "text/*" = editor;
        "text/plain" = editor;
        "application/x-zerosize" = editor; # Empty files
        "application/x-trash" = editor; # Backup files
        "application/json" = editor;
        "application/toml" = editor;
        "application/yaml" = editor;
        "text/markdown" = editor;

        "inode/directory" = "dev.noctalia.luciole.desktop";

        "image/png" = image;
        "image/jpg" = image;
        "image/jpeg" = image;
        "image/svg" = image;

        "x-scheme-handler/tg" = telegram;
        "x-scheme-handler/tonsite" = telegram;
      };
    };
    portal = {
      enable = true;
      extraPortals = [
        inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
        pkgs.xdg-desktop-portal-gtk
      ];
      config = {
        # Overrides the packaged hyprland-portals.conf (default=hyprland;gtk), so keep default
        hyprland = {
          default = [
            "hyprland"
            "gtk"
          ];
          "org.freedesktop.impl.portal.FileChooser" = [
            "luciole"
            "gtk"
          ];
        };
      };
    };
    userDirs.enable = true;
  };
}
