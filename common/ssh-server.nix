{ ... }:
{
  networking.firewall = {
    enable = true;

    interfaces.wg-guest.allowedTCPPorts = [
      22 # SSH
    ];
  };

  services.openssh = {
    enable = true;
    openFirewall = false; # We manage the firewall separately
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
      AllowAgentForwarding = false;
      AllowTcpForwarding = true;
      Macs = [
        "hmac-sha2-256"
        "hmac-sha2-512"
      ];
    };
  };
}
