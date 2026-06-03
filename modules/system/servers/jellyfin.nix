{config, ...}:
{
  services.jellyfin = {
    enable = true;
  };

  services.caddy.virtualHosts."jellyfin.le-fournis.fr" = {
    useACMEHost = "le-fournis.fr";
    extraConfig = ''
      reverse_proxy 127.0.0.1:8096
    '';
  };
}

