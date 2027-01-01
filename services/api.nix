# api.mcds.moe native Go service and Caddy ingress (spec 000006, 000007, 000011, 000014).
{ api-mcds-moe, config, pkgs, ... }:

{
  srv.apps.api = {
    enable = true;
    package = api-mcds-moe.packages.${pkgs.stdenv.hostPlatform.system}.default;
    bindAddress = "127.0.0.1";
    port = 3000;
    environmentFile = config.sops.templates."api.env".path;
  };

  systemd.services.api = {
    after = [ "stalwart.service" ];
    serviceConfig = {
      LogsDirectory = "api";
      RestartSec = "5s";
    };
  };

  # Proxy api.mcds.moe directly with (gdpr) and omit (gate) (spec 000006, 000007, 000011, 000014).
  services.caddy.virtualHosts."api.mcds.moe".extraConfig = ''
    import gdpr http://127.0.0.1:3000
  '';
}
