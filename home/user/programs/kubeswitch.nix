{ pkgs-unstable, ... }:
{
  programs.kubeswitch = {
    enable = true;
    package = pkgs-unstable.kubeswitch;
    settings = {
      kind = "SwitchConfig";
      version = "v1alpha1";
      kubeconfigName = "*";
      kubeconfigStores = [
        {
          kind = "filesystem";
          paths = [
            "~/.kube/static-kubeconfigs/"
            "~/.kube/config"
          ];
        }
        {
          kind = "vault";
          paths = [ "secret/kubeconfig" ];
          config = {
            vaultAPIAddress = "https://openbao.unicornafk.fr:8200";
            vaultEngineVersion = "v2";
            vaultKeyKubeconfig = "kubeconfig";
          };
        }
      ];
    };
  };
}
