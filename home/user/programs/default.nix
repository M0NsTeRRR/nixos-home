{ guiEnabled, ... }:
let
  defaultImports = [
    ./atuin.nix
    ./delta.nix
    ./devenv.nix
    ./gh.nix
    ./git.nix
    ./gpg.nix
    ./home-manager.nix
    ./hwatch.nix
    ./keepassxc.nix
    ./kubecolor.nix
    ./kubeswitch.nix
    ./luciole.nix
    ./onlyoffice.nix
    ./opencode.nix
    ./rclone.nix
    ./shell.nix
    ./starship.nix
    ./tealdeer.nix
    ./trippy.nix
    ./uv.nix
  ];

  guiImports = [
    ./firefox.nix
    ./ghostty.nix
    ./hyprland.nix
    ./noctalia.nix
    ./obs.nix
    ./vscode.nix
  ];
in
{
  imports = defaultImports ++ (if guiEnabled then guiImports else [ ]);
}
