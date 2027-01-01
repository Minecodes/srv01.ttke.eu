# Reverse-tunnel Caddy routes for services on WireGuard peers and the Proxmox VM subnet (spec 000006).
{ ... }:

{
  srv.caddy.peers.books = "10.101.0.2";

  srv.caddy.routes."books.ttke.eu" = {
    peer = "books";
    port = 5000;
    mode = "gdpr";
  };
}
