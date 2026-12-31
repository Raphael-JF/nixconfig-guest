{ pkgs, ...}:
{
  swapDevices = [{
    device = "/var/lib/swapfile";
    size = 8 * 1024; # en MiB, donc 8 Gio
  }];


  fileSystems."/" = {
    device = "/dev/disk/by-uuid/209dd75b-2e77-4b3b-9171-0290e7636c3c";
    fsType = "ext4";
  };

  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/2057-124B";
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
}
