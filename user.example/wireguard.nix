{pkgs, lib, config, ...}:
let 

  wg-helper = import ./functions.nix { inherit config lib; };
in
{
  wg-helper.mkWgQuick {
    interface = "wg0";
    address = [ "
} 
