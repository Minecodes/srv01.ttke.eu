# Bootloader configuration for UEFI host srv01.ttke.eu.
{ ... }:

{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
}
