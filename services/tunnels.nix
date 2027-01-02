# Reverse-tunnel Caddy routes and VM-subnet peer mappings (spec 000006, 000018).
{ ... }:

{
  srv.caddy.peers = {
    books = "10.101.0.2";
    management = "10.101.0.3";
  };

  srv.caddy.routes."books.ttke.eu" = {
    peer = "books";
    port = 5000;
    mode = "gdpr";
  };
}
