{ pkgs, ... }:

{
  time.timeZone = "Europe/Paris";

  i18n = 
    {
      defaultLocale = "fr_FR.UTF-8";
    };

  console.keyMap = "fr";

  environment.systemPackages = with pkgs; [
    kitty.terminfo
  ];
}
