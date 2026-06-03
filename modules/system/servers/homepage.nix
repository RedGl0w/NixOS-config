{config, ...}:
{
  services.homepage-dashboard = {
    enable = true;
    listenPort = 8081;
    allowedHosts = "home.le-fournis.fr";
    settings = {
      title = "Homepage";
      background = "https://images.unsplash.com/photo-1502790671504-542ad42d5189?auto=format&fit=crop&w=2560&q=80";
      language = "fr";
      headerStyle = "clean";
    };
    services = [
      {
        "Services" = [
          {
            "Nextcloud" = {
              icon = "nextcloud.png";
              description = "Self-hosted cloud";
              href = "https://nextcloud.le-fournis.fr/";
            };
          }
          {
            "Jellyfin" = {
              icon = "jellyfin.png";
              description = "Self-hosted media server";
              href = "https://jellyfin.le-fournis.fr/";
            };
          }
          {
            "Qui" = {
              icon = "qui.png";
              description = "Torrent client";
              href = "https://qui.le-fournis.fr/";
            };
          }
          {
            "Home assistant" = {
              icon = "home-assistant.png";
              description = "Home automation";
              href = "https://home-assistant.le-fournis.fr/";

              widget = {
                type = "homeassistant";
                url = "http://127.0.0.1:8084";
                key = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiIzYWQ4YTBiY2IwMzA0ZTlmOTg2NmI3YzJjZjNiYTI0NSIsImlhdCI6MTc3OTcxODYyMiwiZXhwIjoyMDk1MDc4NjIyfQ.qGw4F8wsli9unG4X-3qcQLtkLm_tou2sUarI-elo1Ko";

                custom = [
                  {
                    template = "{{ states.sensor.meter_ae61_temperature.state }} °C";
                    label = "Température";
                  }
                  {
                    template = "{{ states.sensor.meter_ae61_humidite.state }} %";
                    label = "Humidité";
                  }
                ];
              };
            };
          }
        ];
      }
    ];
    
    widgets = [
      {
        resources = {
          cpu = true;
          memory = true;
          disk = "/";
        };
      }
      {
        search = {
          provider = "duckduckgo";
          target = "_blank";
        };
      }
    ];
  };

  services.caddy.virtualHosts."home.le-fournis.fr" = {
    useACMEHost = "le-fournis.fr";
    extraConfig = ''
      reverse_proxy 127.0.0.1:8081
    '';
  };
}

