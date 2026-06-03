{config, ...}:
{

  services.home-assistant = {
    enable = true;
    extraComponents = [
      "analytics"
      "google_translate"
      "met"
      "radio_browser"
      "shopping_list"
      "isal"
      "switchbot"
    ];
    config = {
      default_config = {};
      http = {
        server_host = ["0.0.0.0"];
        server_port = 8084;
        trusted_proxies = [ "127.0.0.1" ];
        use_x_forwarded_for = true;
      };
    };
  };

  services.caddy.virtualHosts."home-assistant.le-fournis.fr" = {
    useACMEHost = "le-fournis.fr";
    extraConfig = ''
      reverse_proxy 127.0.0.1:8084
    '';
  };
}

