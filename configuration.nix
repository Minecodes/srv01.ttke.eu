# Top-level NixOS configuration for srv01.ttke.eu.
{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./host/boot.nix
    ./host/network.nix
    ./host/comin.nix
    ./host/wireguard.nix
    ./services/mcds.nix
    ./services/api.nix
    ./services/hilfe.nix
    ./services/pics.nix
    ./services/cap.nix
    ./services/stalwart.nix
    ./services/pocket-id.nix
    ./services/tinyauth.nix
    ./services/ntfy.nix
    ./services/tunnels.nix
  ];

  srv.secrets.enable = true;

  srv.base = {
    enable = true;
    adminUser = "thies";
    authorizedKeys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPNuKTTUDKdn/DYS33Wdkjp/7dEhQNsE+zH0lWzftP/Z"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBbVha1jQqhF+xvEB0L48H8F7OqyoSJ7Hyeo8otzoCSg"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAoYzQl2cSQCl2NEWY0/dt8LkHre11guZ7HQOtUKPBpL"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIG+7pVXQNL+VvwrpInaKW1Xzvp26kmBmwsNwCcLxV727"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJlC4Jl3pPiuGm/zDcJ76tzEZA1Y7lgTFdqJwOl4RXAL"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPyWNtDbTSoy96oFic4A/LpE8kvqDVPdZGCny9fxC9Mv"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAID3KBoPrTrNboWxNmGl4ptPej2oUrc5kYcRX21yC8Wyv"
    ];
  };

  system.stateVersion = "26.05";
}
