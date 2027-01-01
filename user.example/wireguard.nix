{ lib, config, ... }:

let
  wg = import ../common/functions/wireguard.nix { inherit config lib; };

in
lib.mkMerge [
  (wg.mkWgQuick {
    interface = "wg-guest";
    address = [ "10.102.0.2/24" ];
    privateKeySecret = "wg-guest-private";

    peers = [
      # server
      {
        publicKey = "7DFI4PCGtfOCOjOJXnoTvwgGB8XrCdzaH2CnVB1nJgg=";
        allowedIPs = [ "10.102.0.1/32" ];
        endpoint = "raph-server.duckdns.org:51822";
        persistentKeepalive = 25;
      }
    ];
  })

  {
    sops.secrets."wg-guest-private" = {
      sopsFile = ./wireguard.key;
      format = "binary";
    };

    networking.firewall = {

      interfaces.wg-guest.allowedTCPPorts = [
        47984 47989 47990 48010
      ];

      interfaces.wg-guest.allowedUDPPorts = [
        47998 47999 48000 48002 48010
      ];
    };

    # telling NetworkManager to ignore the wg-guest interface so it doesn't try to manage it and break the connection
    networking.networkmanager.settings = {
      keyfile.unmanaged-devices = "interface-name:wg-guest";
    };
  }
]
