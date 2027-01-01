# mcds.moe Podman container and Caddy ingress (spec 000006, 000008, 000014).
{ ... }:

{
  srv.podman = {
    enable = true;
    containers."mcds.moe" = {
      image = "codeberg.org/minecodes/mcds.moe:88c4798c2ba8ea8044895a26db23a071e2b212dc";
      hostPort = 11110;
      containerPort = 80;
      autoStart = true;
    };
  };

  srv.caddy.enable = true;

  # Protect mcds.moe with CAP-gate while bypassing legal pages and Astro assets via GDPR proxy (spec 000007, 000008, 000014).
  services.caddy.virtualHosts."mcds.moe".extraConfig = ''
    @legal path /imprint /imprint/* /privacy /privacy/* /_astro/*
    handle @legal {
      import gdpr http://127.0.0.1:11110
    }
    handle {
      import gate http://127.0.0.1:11110
    }
  '';
}
