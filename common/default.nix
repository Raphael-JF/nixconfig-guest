{ ... }:
{
  imports = [
    ./bash.nix
    ./boot.nix
    ./kitty.nix
    ./locale.nix
    ./nvim.nix
    ./packages.nix
    ./security.nix
    ./gnome.nix
  ];
  system.stateVersion = "26.11";    
}
