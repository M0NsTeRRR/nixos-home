{
  pkgs-unstable,
  mySystem,
  hostName,
  ...
}:
let
  flake = "/home/${mySystem.user.name}/development/nixos-home";
in
{
  programs.vscode = {
    enable = true;
    package = pkgs-unstable.vscode;
    profiles.default = {
      userSettings = {
        "chat.disableAIFeatures" = true;
        "containers.containerClient" = "com.microsoft.visualstudio.containers.podman";
        "containers.orchestratorClient" = "com.microsoft.visualstudio.orchestrators.podmancompose";
        "dev.containers.dockerComposePath" = "podman-compose";
        "dev.containers.dockerPath" = "podman";
        "dev.containers.dockerSocketPath" = "/var/run/podman/podman.sock";
        # https://code.visualstudio.com/api/references/vscode-api#CodeActionKind
        "editor.codeActionsOnSave" = {
          "source.organizeImports" = "always";
          "source.fixAll" = "always";
        };
        "editor.formatOnSave" = true;
        "extensions.autoUpdate" = "off";
        "extensions.autoCheckUpdates" = false;
        "extensions.ignoreRecommendations" = true;
        "files.autoSave" = "onFocusChange";
        "files.dialog.defaultPath" = "/home/${mySystem.user.name}/development";
        "git.autofetch" = true;
        "git.confirmSync" = false;
        "git.defaultCloneDirectory" = "/home/${mySystem.user.name}/development";
        "git.replaceTagsWhenPull" = true;
        "githubPullRequests.openPullLinks" = false;
        "githubPullRequests.terminalLinksHandler" = "github";
        "go.alternateTools" = {
          "customFormatter" = "golangci-lint";
        };
        "go.formatFlags" = [
          "fmt"
          "--stdin"
        ];
        "go.formatTool" = "custom";
        "go.lintFlags" = [
          "--path-mode=abs"
          "--fast-only"
        ];
        "go.lintTool" = "golangci-lint";
        "nix.enableLanguageServer" = true;
        "nix.serverPath" = "nixd";
        "nix.serverSettings".nixd = {
          nixpkgs.expr = "import (builtins.getFlake \"${flake}\").inputs.nixpkgs-unstable { }";
          options = {
            nixos.expr = "(builtins.getFlake \"${flake}\").nixosConfigurations.${hostName}.options";
            home-manager.expr = "(builtins.getFlake \"${flake}\").nixosConfigurations.${hostName}.options.home-manager.users.type.getSubOptions []";
          };
        };
        "python.languageServer" = "None";
        "python.missingPackage.severity" = "Error";
        "python.testing.pytestArgs" = [ "-vv" ];
        "python.testing.pytestEnabled" = true;
        "remote.defaultExtensionsIfInstalledLocally" = [ ];
        "telemetry.editStats.enabled" = false;
        "telemetry.feedback.enabled" = false;
        "telemetry.telemetryLevel" = "off";
        "terminal.integrated.initialHint" = false;
        "terminal.integrated.fontFamily" = "'JetBrainsMono NF'";
        "terminal.integrated.suggest.enabled" = false;
        "terminal.integrated.stickyScroll.enabled" = false;
        "update.mode" = "none";
        "update.showReleaseNotes" = false;
        "window.titleBarStyle" = "native";
        "workbench.colorTheme" = "Dark Modern";
      };

      extensions = with pkgs-unstable.vscode-extensions; [
        # remote
        ms-vscode-remote.remote-ssh
        ms-vscode-remote.remote-containers
        # go
        golang.go
        # rust
        rust-lang.rust-analyzer
        llvm-vs-code-extensions.lldb-dap
        ms-vscode.hexeditor
        # python
        ms-python.python
        ms-python.debugpy
        # astral-sh.ty
        charliermarsh.ruff
        # github
        github.vscode-github-actions
        github.vscode-pull-request-github
        # kubernetes
        ms-kubernetes-tools.vscode-kubernetes-tools
        ms-azuretools.vscode-containers
        # misc
        eamodio.gitlens
        jnoortheen.nix-ide
        editorconfig.editorconfig
        redhat.vscode-yaml
        tombi-toml.tombi
        # d2lang.d2lang
        ms-vscode.makefile-tools
      ];
    };
  };
}
