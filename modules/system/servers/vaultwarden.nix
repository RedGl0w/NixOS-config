{...}:
{
  services.vaultwarden = {
    # TODO : fixme
    # enable = true;
    backupDir = "/var/local/vaultwarden/backup";
    environmentFile = "/var/lib/vaultwarden/vaultwarden.env";
    config = {
        DOMAIN = "https://vaultwarden.le-fournis.fr/";
        SIGNUPS_ALLOWED = false;

        ROCKET_ADDRESS = "127.0.0.1";
        ROCKET_PORT = 8085;
        ROCKET_LOG = "critical";
    };
  };

  services.caddy.virtualHosts."vaultwarden.le-fournis.fr" = {
    useACMEHost = "le-fournis.fr";
    extraConfig = ''
      reverse_proxy 127.0.0.1:8085
    '';
  };
}

