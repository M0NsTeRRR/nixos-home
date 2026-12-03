{
  pkgs,
  config,
  mySystem,
  ...
}:
{
  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Classic";
    size = 24;
  };

  fonts.fontconfig.enable = true;

  dconf = {
    enable = true;
    settings = {
      "org/cinnamon/desktop/applications/terminal".exec = "ghostty";
      "org/gnome/desktop/interface".color-scheme = "prefer-dark";
      "org/virt-manager/virt-manager/connections" = {
        uris = [ "qemu:///system" ];
        autoconnect = [ "qemu:///system" ];
      };
    };
  };

  qt = {
    enable = true;
    style.name = "adwaita-dark";
    platformTheme.name = "qt6ct";
  };

  gtk = {
    enable = true;

    theme = {
      name = "Orchis-Dark-Compact";
      package = pkgs.orchis-theme;
    };

    iconTheme = {
      package = pkgs.papirus-icon-theme;
      name = "Papirus-Dark";
    };

    font = {
      name = "Sans";
      size = 12;
    };

    gtk3.bookmarks = [
      "file:///home/${mySystem.user.name}/Desktop Desktop"
      "file:///home/${mySystem.user.name}/Documents Documents"
      "file:///home/${mySystem.user.name}/Downloads Downloads"
      "file:///home/${mySystem.user.name}/development Development"
      "file:///home/${mySystem.user.name}/Music Music"
      "file:///home/${mySystem.user.name}/Pictures Pictures"
      "file:///home/${mySystem.user.name}/Videos Videos"
      "file:///mnt/backup Backup"
      "file:///mnt/multimedia Multimedia"
    ];

    gtk4.theme = config.gtk.theme;
  };
}
