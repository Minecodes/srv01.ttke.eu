# Multi-domain Tinyauth forward-auth instances and starter reverse-tunnel routes (spec 000006, 000018).
{ config, ... }:

let
  mkInstance = appUrl: port: {
    inherit appUrl port;
    environmentFile = config.sops.templates."tinyauth.env".path;
    providers.pocketid = {
      name = "Pocket ID";
      clientId = "c22f36a5-a78c-4662-8cac-785eda31b900";
      issuerUrl = "https://id.mcds.moe";
      scopes = [ "openid" "profile" "email" "groups" ];
    };
  };
in
{
  srv.tinyauth.instances = {
    mcds = mkInstance "https://auth.mcds.moe" 3010;
    ttke = mkInstance "https://auth.ttke.eu" 3011;
    thohme = mkInstance "https://auth.thohme.de" 3012;
    minecodes = mkInstance "https://auth.minecodes.de" 3013;
  };

  srv.caddy.routes = {
    "status.ttke.eu" = {
      peer = "management";
      port = 3002;
      mode = "tinyauth";
      groups = [ "uptime" "management" "admins" ];
    };

    "home.mcds.moe" = {
      peer = "management";
      port = 11111;
      mode = "tinyauth";
      groups = [ "family" "admins" ];
    };

    "homebox.ttke.eu" = {
      peer = "management";
      port = 7745;
      mode = "tinyauth";
    };

    "pve.ttke.eu" = {
      peer = "srv05";
      port = 8006;
      scheme = "https";
      insecureTls = true;
      mode = "tinyauth";
      groups = [ "admins" ];
    };
  };
}
