# Dedicated Cap service and Caddy ingress (spec 000006, 000007, 000014).
{ config, ... }:

{
  srv.cap = {
    enable = true;
    image = "docker.io/tiago2/cap:latest";
    port = 11118;
    valkeyMaxMemory = "128mb";
    analytics = {
      backend = "duckdb";
      retentionDays = 30;
      logChallenges = false;
    };
    environmentFile = config.sops.templates."cap.env".path;
  };

  srv.capGate = {
    enable = true;
    image = "ghcr.io/tiagozip/cap-gate:latest";
    port = 11115;
    capEndpoint = "https://cap.mcds.moe/445df892e0/";
    events = true;
    maze = true;
    mazeDenied = true;
    policy = {
      bots = [
        {
          name = "mcds-legal-bypass";
          expression = ''host == "mcds.moe"'';
          path_regex = "^/(imprint|privacy)(/.*)?$|^/_astro/";
          action = "ALLOW";
        }
        { import = "(cap)/bad-clients.yaml"; }
        { import = "(cap)/ai-crawlers.yaml"; }
        {
          import = "(cap)/signed-bots.yaml";
          except = [
            "signed-security"
            "signed-ai-crawlers"
            "signed-other"
          ];
        }
        { import = "(cap)/search-engines.yaml"; }
        { import = "(cap)/fake-search-engines.yaml"; }
        { import = "(cap)/link-previews.yaml"; }
        { import = "(cap)/well-known.yaml"; }
        {
          name = "everyone";
          path_regex = ".*";
          action = "CHALLENGE";
        }
      ];
      status_codes = {
        CHALLENGE = 200;
        DENY = 403;
      };
    };
    environmentFile = config.sops.templates."cap-gate.env".path;
  };

  # cap.mcds.moe omits (gate) so browsers and CAP-gate can reach it directly (spec 000007).
  # Strip tracking headers while preserving User-Agent for Cap non-browser detection (spec 000014).
  services.caddy.virtualHosts."cap.mcds.moe".extraConfig = ''
    reverse_proxy http://127.0.0.1:11118 {
      header_up -X-Forwarded-For
      header_up -X-Real-IP
      header_up -Forwarded
      header_up -Referer
      header_up -True-Client-IP
      header_up -Accept-Language
    }
  '';
}
