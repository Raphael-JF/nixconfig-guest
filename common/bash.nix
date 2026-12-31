{ lib, pkgs, config,... }:
{
  environment.systemPackages = with pkgs; [
    eza
    nerd-fonts.fira-code
  ];

  programs.bash = {
    enable = true;

    shellAliases = lib.mkMerge ([{
      battery = "cat /sys/class/power_supply/BAT0/capacity";
      rebuild = "nh os switch ~/nixconfig-guest -H ${config.networking.hostName}";

      ls = "eza --icons=auto";
      ll = "eza --icons=auto -lah --group";
      la = "eza --icons=auto -a";
      lt = "eza --icons=auto --tree --level=2";

      gst = "git status";
      ga = "git add";
      gaa = "git add --all";
      gc = "git commit";
      gcm = ''git commit -m'';
      gp = "git push";
      gpl = "git pull";
      gl = "git log --oneline --graph --decorate --all";


      "scan-disks" = "lsblk -o NAME,FSTYPE,SIZE,MOUNTPOINT,LABEL,MODEL";
    }]);

  };
}
