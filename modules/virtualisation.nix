{ pkgs, ... }:
{
  virtualisation.docker = {
    enable = true;
    package = pkgs.docker_29;
    logDriver = "json-file";
    daemon.settings = {
      ipv6 = true;
      experimental = true;
      userland-proxy = false;
      features.cdi = true;
      data-root = "/home/docker";
      log-opts = {
        "max-size" = "10m";
        "max-file" = "3";
      };
    };
  };

  virtualisation.virtualbox.host.enable = true;
  virtualisation.virtualbox.host.enableExtensionPack = true;
}
