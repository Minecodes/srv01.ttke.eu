# Pocket ID passkey OIDC provider and Caddy ingress (spec 000006, 000007, 000017).
{ config, ... }:

{
  srv.pocketId = {
    enable = true;
    appUrl = "https://id.mcds.moe";
    port = 1411;
    trustProxy = true;
    analyticsDisabled = true;
    encryptionKeyFile = config.sops.secrets."POCKET_ID_ENCRYPTION_KEY".path;
  };

  # Omit (gate) so server-to-server OIDC endpoints stay directly reachable; forward X-Forwarded-For (spec 000006, 000007, 000017).
  services.caddy.virtualHosts."id.mcds.moe".extraConfig = ''
    reverse_proxy http://127.0.0.1:1411
  '';
}
