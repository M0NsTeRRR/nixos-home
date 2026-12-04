{ lib, ... }:
{
  options.mySystem = {
    battery.enable = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Enable battery configurations.";
    };
    game.enable = lib.mkOption {
      type = with lib.types; bool;
      default = false;
      description = "Enable Game.";
    };
    git = {
      email = lib.mkOption {
        type = with lib.types; str;
        default = "ludovic.ortega@adminafk.fr";
        description = "Git email.";
      };
      signingKey = lib.mkOption {
        type = with lib.types; str;
        default = "81E390A404C7D583A6D6958E22F86C9B1BEC401D";
        description = "Git signing key.";
      };
    };
    gui.enable = lib.mkOption {
      type = with lib.types; bool;
      default = true;
      description = "Enable GUI.";
    };
    nvidia.enable = lib.mkOption {
      type = with lib.types; bool;
      default = false;
      description = "Enable NVIDIA.";
    };
    openlinkhub = {
      enable = lib.mkOption {
        type = with lib.types; bool;
        default = false;
        description = "Enable the udev rules required by OpenLinkHub.";
      };
      smbus = lib.mkOption {
        type = with lib.types; str;
        default = "i2c-0";
        description = "SMBus controller of the RGB memory (see `i2cdetect -l`).";
      };
    };
    solaar.enable = lib.mkOption {
      type = with lib.types; bool;
      default = false;
      description = "Enable solaar.";
    };
    stateVersion = lib.mkOption {
      type = with lib.types; str;
      description = "Pinned version shared by system.stateVersion and home.stateVersion.";
    };
    thunderbolt.enable = lib.mkOption {
      type = with lib.types; bool;
      default = false;
      description = "Enable thunderbolt.";
    };
    usbguard = {
      enable = lib.mkOption {
        type = with lib.types; bool;
        default = false;
        description = "Enable USBGuard.";
      };
      rules = lib.mkOption {
        type = with lib.types; str;
        default = "";
        example = [ ];
        description = "USBGuard rules.";
      };
    };
    user = {
      name = lib.mkOption {
        type = with lib.types; str;
        default = "lortega";
        description = "Configure your user.";
      };
      authorizedKeys = lib.mkOption {
        type = with lib.types; listOf singleLineStr;
        default = [
          "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDvw79Nxlt23DXgQTglV7pw3HdHuTrDEWrlGTHhbWie1 lortega"
        ];
        description = "SSH public keys to authorize for this user.";
      };
    };
    vpn = {
      enable = lib.mkOption {
        type = with lib.types; bool;
        default = false;
        description = "Enable VPN.";
      };
      addresses = lib.mkOption {
        type = with lib.types; listOf str;
        default = [ ];
        example = [ "192.168.2.1/24" ];
        description = "The IP addresses of the interface.";
      };
    };
  };
}
