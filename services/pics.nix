# pics.mcds.moe Podman container and Caddy ingress (spec 000006, 000007, 000012, 000014).
{ ... }:

{
  srv.podman = {
    enable = true;
    containers."pics.mcds.moe" = {
      image = "ghcr.io/minecodes/pics.mcds.moe:sha-ae5dde0";
      hostPort = 11114;
      containerPort = 8080;
      autoStart = true;
      extraOptions = [
        "--read-only"
        "--cap-drop=ALL"
        "--security-opt=no-new-privileges:true"
        "--tmpfs=/tmp:rw,noexec,nosuid,size=16m"
      ];
    };
  };

  srv.caddy.enable = true;

  # Protect pics.mcds.moe with CAP-gate and GDPR header stripping (spec 000006, 000007, 000012, 000014).
  services.caddy.virtualHosts."pics.mcds.moe".extraConfig = ''
    import gate http://127.0.0.1:11114
  '';
}
