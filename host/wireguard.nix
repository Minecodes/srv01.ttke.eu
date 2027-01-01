# WireGuard wg0 hub for split-tunnel KDE Connect and reverse tunnels (spec 000004, 000005).
{ config, ... }:

{
  srv.wireguard = {
    enable = true;
    ips = [ "10.100.0.1/24" "fd31:bf08:57cb::1/128" ];
    listenPort = 51820;
    privateKeyFile = config.sops.secrets."wireguard_private_key".path;

    peers = [
      {
        name = "mc5";
        publicKey = "3A4aCbJqUAuZClUJFcl9udY2ovFSqIwsBhdYnrYyuk4=";
        allowedIPs = [ "10.100.0.2/32" "fd31:bf08:57cb::2/128" ];
      }
      {
        name = "laptop";
        publicKey = "9AFvSRlMLF7V5MAfHO4CZCCr4ctv2bvhPJVQ9adQ3TU=";
        allowedIPs = [ "10.100.0.3/32" "fd31:bf08:57cb::3/128" ];
      }
      {
        name = "phone";
        publicKey = "KvaDRs4LC9ACeHngR3chXoD+8dkvLkm14ooueqeBans=";
        allowedIPs = [ "10.100.0.4/32" "fd31:bf08:57cb::4/128" ];
      }
      {
        name = "pc";
        publicKey = "Z+wfVHl+9yJ2jl6YZrltiBVd48sTHF5it+WVqJr36Fo=";
        allowedIPs = [ "10.100.0.5/32" "fd31:bf08:57cb::5/128" ];
      }
      {
        name = "jumppi";
        publicKey = "efns4rWoU/24CIRMRCXFPymCPBMilF4K/nvDdhteLT8=";
        allowedIPs = [ "10.100.0.6/32" "fd31:bf08:57cb::6/128" ];
      }
      {
        name = "troja";
        publicKey = "M0i1q7f0pSQM6P5ym4684Y/ZXZ7djEhS35NrtXR5jkY=";
        allowedIPs = [ "10.100.0.7/32" "fd31:bf08:57cb::7/128" ];
      }
      {
        name = "srv04";
        publicKey = "jtyGHGCdJRvFu2wm9hTOvABdxf5GJCE14YpH5Laxqxo=";
        allowedIPs = [ "10.100.0.8/32" "fd31:bf08:57cb::8/128" ];
      }
      {
        name = "srv05";
        publicKey = "RJvMSvKpdvfvZS6chc4ywM9+thxk+q1DVpvH+wwfpSI=";
        # Host address first so srv.caddy.routes resolve srv05 to 10.100.0.9; then the Proxmox VM subnet (spec 000005).
        allowedIPs = [
          "10.100.0.9/32"
          "fd31:bf08:57cb::9/128"
          "10.101.0.0/24"
          "fd31:bf08:57cb:1::/64"
        ];
      }
      {
        name = "books";
        publicKey = "fJ0OFhsRqsWu8kYKEM4uPYNggjAwDhhfSBb4DZRoATk=";
        allowedIPs = [ "10.100.0.101/32" "fd31:bf08:57cb::a1/128" ];
      }
    ];
  };
}
