{config, ...}:
{
  services.homepage-dashboard = {
    enable = true;
    listenPort = 8082;
    allowedHosts = "home.le-fournis.fr";
    settings = {
      title = "Homepage";
      background = "https://images.unsplash.com/photo-1502790671504-542ad42d5189?auto=format&fit=crop&w=2560&q=80";
      language = "fr";
      headerStyle = "clean";
    };
    services = [
      {
        "Storage" = [
          {
            "Nextcloud" = {
              icon = "nextcloud.png";
              description = "Self-hosted cloud";
              href = "https://nextcloud.le-fournis.fr/";
            };
          }
        ];
      }
    ];
  };

  services.caddy.virtualHosts."home.le-fournis.fr" = {
    useACMEHost = "le-fournis.fr";
    extraConfig = ''
      reverse_proxy 127.0.0.1:8082
    '';
  };
}

