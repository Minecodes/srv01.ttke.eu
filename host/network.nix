# Host networking, FQDN, and dual-stack IPv4/IPv6 configuration (spec 000004).
{ ... }:

{
  networking.hostName = "srv01";
  networking.domain = "ttke.eu";

  services.resolved.enable = true;

  networking.networkmanager = {
    enable = true;
    dns = "systemd-resolved";
    settings.main.no-auto-default = "*";

    ensureProfiles.profiles.ens3 = {
      connection = {
        id = "ens3";
        type = "ethernet";
        interface-name = "ens3";
        autoconnect = true;
        autoconnect-priority = 100;
      };

      # Public IPv4 62.83.17.163 via DHCPv4.
      ipv4.method = "auto";

      # Public IPv6 2a0a:4cc0:61:4965:94b5:c7ff:fec2:a22a/64.
      ipv6 = {
        method = "manual";
        address1 = "2a0a:4cc0:61:4965:94b5:c7ff:fec2:a22a/64";
        gateway = "fe80::1";
      };
    };
  };
}
