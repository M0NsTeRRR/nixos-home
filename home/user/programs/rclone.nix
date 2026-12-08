{ pkgs-unstable, ... }:
{
  programs.rclone = {
    enable = true;
    package = pkgs-unstable.rclone;
    remotes = {
      nas_s3 = {
        config = {
          endpoint = "https://nas.unicornafk.fr:30292";
          env_auth = true;
          location_constraint = "";
          provider = "Minio";
          region = "eu-west-1";
          server_side_encryption = "";
          type = "s3";
        };
      };
      remote_s3 = {
        config = {
          endpoint = "https://s3.swiss-backup03.infomaniak.com";
          env_auth = true;
          location_constraint = "";
          provider = "Minio";
          region = "us-east-1";
          server_side_encryption = "";
          type = "s3";
        };
      };
    };
  };
}
