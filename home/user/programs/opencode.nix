{ pkgs, pkgs-unstable, ... }:
let
  anthropic-skills = pkgs.fetchFromGitHub {
    owner = "anthropics";
    repo = "skills";
    rev = "719bc4d770751e89b8937629f83a2f87bcdef070";
    hash = "sha256-Gr9LatjawHHK9uKpoclWoiDHZ0NTpP3/4Pmeatl8p/Q=";
  };
in
{
  home.packages = [ pkgs-unstable.claude-code ];

  programs.opencode = {
    enable = true;
    package = pkgs-unstable.opencode;

    cli.theme.name = "opencode";

    skills.skill-creator = "${anthropic-skills}/skills/skill-creator";

    settings = {
      share = "disabled";
      update = "disable";

      permissions = [
        {
          action = "*";
          resource = "*";
          effect = "ask";
        }

        {
          action = "read";
          resource = "*";
          effect = "allow";
        }
        {
          action = "edit";
          resource = "*";
          effect = "ask";
        }
        {
          action = "glob";
          resource = "*";
          effect = "allow";
        }
        {
          action = "grep";
          resource = "*";
          effect = "allow";
        }
        {
          action = "shell";
          resource = "*";
          effect = "ask";
        }
        {
          action = "subagent";
          resource = "*";
          effect = "ask";
        }
        {
          action = "skill";
          resource = "*";
          effect = "ask";
        }
        {
          action = "webfetch";
          resource = "*";
          effect = "ask";
        }
        {
          action = "websearch";
          resource = "*";
          effect = "ask";
        }
        {
          action = "external_directory";
          resource = "*";
          effect = "ask";
        }
        # env file
        {
          action = "read";
          resource = "*.env";
          effect = "ask";
        }
        {
          action = "read";
          resource = "*.env.*";
          effect = "ask";
        }
        {
          action = "read";
          resource = "*.env.example";
          effect = "allow";
        }
      ];

      plugins = [
        "@dietrichgebert/ponytail@v5.4.0"
        "superpowers@git+https://github.com/obra/superpowers.git#v7.1.0"
      ];
    };
  };

}
