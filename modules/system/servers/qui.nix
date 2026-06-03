{config, ...}:
{
  sops.secrets."qui/secret" = {
    owner = "root";
    mode = "0400";
  };

  services.qui = {
    enable = true;
    openFirewall = false;
    settings.host = "127.0.0.1";
    settings.port = 8082;
    secretFile = config.sops.secrets."qui/secret".path; 
  };

  services.qbittorrent = {
    enable = true;
    webuiPort = 8083;
  };

  services.caddy.virtualHosts."qui.le-fournis.fr" = {
    useACMEHost = "le-fournis.fr";
    extraConfig = ''
      reverse_proxy 127.0.0.1:8082
    '';
  };
}

