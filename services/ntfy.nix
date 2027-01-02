# Declarative ntfy push notification service and Caddy ingress (spec 000006, 000007, 000019).
{ config, ... }:

{
  srv.ntfy = {
    enable = true;
    baseUrl = "https://ntfy.mcds.moe";
    port = 2586;
    behindProxy = true;
    authDefaultAccess = "deny-all";
    enableLogin = true;
    requireLogin = true;
    enableSignup = false;
    upstreamBaseUrl = "https://ntfy.sh";
    enableCache = true;
    enableAttachments = true;
    enableWebPush = true;
    environmentFile = config.sops.templates."ntfy.env".path;
    authAccess = [
      "scripts:status:wo"
      "uptime:uptime:wo"
      "agents:*-agent:rw"
      "*:backup:wo"
      "*:uptime:ro"
    ];
  };

  # Omit (gate) so mobile apps, scripts, and webhooks stay directly reachable; forward X-Forwarded-For (spec 000006, 000007, 000019).
  services.caddy.virtualHosts."ntfy.mcds.moe".extraConfig = ''
    reverse_proxy http://127.0.0.1:2586
  '';
}
