{
  pkgs,
  pkgs-unstable,
  config,
  lib,
  ...
}:
let
  openlinkhubUdev = pkgs.runCommand "openlinkhub-udev" { } ''
    mkdir -p $out/lib/udev/rules.d
    sed -e '/^KERNEL=="uinput"/d' -e 's/OWNER="openlinkhub"/TAG+="uaccess"/' \
      ${pkgs-unstable.openlinkhub}/etc/udev/rules.d/99-openlinkhub.rules \
      > $out/lib/udev/rules.d/70-openlinkhub.rules
    # RAM RGB : accès au bus SMBus
    echo 'KERNEL=="${config.mySystem.openlinkhub.smbus}", MODE="0660", TAG+="uaccess"' \
      >> $out/lib/udev/rules.d/70-openlinkhub.rules
  '';
in
{
  config = lib.mkIf config.mySystem.openlinkhub.enable {
    hardware.i2c.enable = true;
    services.udev.packages = [ openlinkhubUdev ];
  };
}
