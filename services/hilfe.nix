# hilfe.thohme.de Podman container and Caddy ingress (spec 000006, 000007, 000010, 000014).
{ ... }:

{
  srv.podman = {
    enable = true;
    containers."hilfe.thohme.de" = {
      image = "codeberg.org/minecodes/hilfe.thohme.de:cc6987394f5da593dafe2eb8b3d655cf7606c68b";
      hostPort = 11117;
      containerPort = 80;
      autoStart = true;
    };
  };

  srv.caddy.enable = true;

  # Protect hilfe.thohme.de with CAP-gate and GDPR header stripping (spec 000006, 000007, 000010, 000014).
  services.caddy.virtualHosts."hilfe.thohme.de".extraConfig = ''
    import gate http://127.0.0.1:11117
  '';
}
