# Stalwart mail server and Caddy ingress (spec 000006, 000007, 000009).
{ config, ... }:

{
  srv.stalwart = {
    enable = true;
    hostname = "mail.mcds.moe";
    httpPort = 8080;
    fallbackAdminUser = "admin";
    fallbackAdminSecretFile = config.sops.secrets."STALWART_ADMIN_PASSWORD".path;
  };

  # Proxy mail.mcds.moe JMAP and webadmin directly to Stalwart with X-Forwarded-For (spec 000006, 000007, 000009).
  services.caddy.virtualHosts = {
    "mail.mcds.moe".extraConfig = ''
      reverse_proxy http://127.0.0.1:8080
    '';

    # Forward HTTP-01 ACME challenges for Stalwart built-in ACME; Caddy handles its own challenges first (spec 000006, 000009).
    "http://mail.mcds.moe".extraConfig = ''
      handle /.well-known/acme-challenge/* {
        reverse_proxy http://127.0.0.1:8080
      }

      handle {
        redir https://{host}{uri} permanent
      }
    '';

    "http://srv01.ttke.eu".extraConfig = ''
      handle /.well-known/acme-challenge/* {
        reverse_proxy http://127.0.0.1:8080
      }
    '';
  };
}
