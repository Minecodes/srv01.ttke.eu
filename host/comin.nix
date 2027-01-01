# Automated GitOps pull deployment via comin (spec 000016).
{ ... }:

{
  srv.comin = {
    enable = true;
    hostname = "srv01";
    remoteUrl = "https://github.com/Minecodes/srv01.ttke.eu.git";
    branch = "main";
    operation = "switch";
    pollPeriod = 300;
    sshKeyFile = "/etc/ssh/ssh_host_ed25519_key";
    gpgPublicKeyPaths = [ ];
  };
}
