# srv01.ttke.eu NixOS configuration flake (spec 000003).
{
  description = "NixOS configuration for srv01.ttke.eu";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";

    nix-servers = {
      url = "github:Minecodes/nix-servers";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    comin = {
      url = "github:nlewo/comin";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    secrets.url = "git+ssh://git@codeberg.org/Minecodes/secrets.git";

    api-mcds-moe = {
      url = "git+https://codeberg.org/Minecodes/api.mcds.moe.git";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, nix-servers, sops-nix, comin, secrets, api-mcds-moe }:
    {
      nixosConfigurations.srv01 = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit api-mcds-moe; };
        modules = [
          { nixpkgs.overlays = [ comin.overlays.default ]; }
          nix-servers.nixosModules.default
          sops-nix.nixosModules.sops
          comin.nixosModules.comin
          secrets.nixosModules.srv01
          ./configuration.nix
        ];
      };
    };
}
