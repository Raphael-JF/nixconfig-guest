{ lib, pkgs, config, ...}:
{

  imports = [
    ./wireguard.nix
    ./nix.nix
    ./user.nix
  ];
  virtualisation.vmVariant = {
    virtualisation.memorySize = 4096;   # à ajuster à la RAM de son PC
    virtualisation.cores = 2;
    users.users.mamie.initialPassword = "test";  # adapte le nom d'utilisateur
    virtualisation.sharedDirectories.host-ssh = {
      source = "/etc/ssh";
      target = "/mnt/host-ssh";
    };

    sops.age.sshKeyPaths = lib.mkForce [
      "/mnt/host-ssh/ssh_host_ed25519_key"
    ];
  };


  swapDevices = [{
    device = "/var/lib/swapfile";
    size = 8 * 1024; # en MiB, donc 8 Gio
  }];


  fileSystems."/" = {
    device = "/dev/disk/by-uuid/XXXX";
    fsType = "ext4";
  };

  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/XXXX";
    fsType = "vfat";
  };

  fileSystems."/mnt/windows" = {
    device = "/dev/disk/by-uuid/XXXXXXXXXXXXXXXX"; # lsblk -f
    fsType = "ntfs3";
    options = [
      "uid=1000"            # vérifie avec `id -u`
      "gid=100"             # groupe users
      "umask=022"
      "windows_names"       # interdit les noms invalides sous Windows
      "nofail"              # le boot continue si le montage échoue
      "x-gvfs-show"         # affiche le volume dans Nautilus
      "x-gvfs-name=Windows" # nom affiché
    ];
  };

  networking.hostName = "PC-katty";
  networking.networkmanager.enable = true;

  environment.systemPackages = with pkgs; [
    ffmpegthumbnailer # minitatures for videos
    poppler # miniatures for pdfs
    gdk-pixbuf # minituares for images

    firefox
    chromium
    libreoffice
    vlc
  ];
}
