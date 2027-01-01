{ pkgs, lib, ... }:
{

  config = {

    environment.systemPackages = with pkgs; [
      gnomeExtensions.no-overview
    ];

    services.libinput.enable = true; # Enable libinput for touchpad and mouse support

    services.xserver = {
      enable = true;
      xkb.layout = "fr";
    };

    services.displayManager.gdm.enable = true;
    services.desktopManager.gnome.enable = true;

    services.gnome.core-apps.enable = true;
    services.gnome.core-developer-tools.enable = false;
    services.gnome.games.enable = true;
    
    programs.dconf.profiles.user.databases = [
      { lockAll = true;
        settings = {
          # --- Extensions ---
          "org/gnome/shell" = {
              enabled-extensions = [
                "no-overview@fthx"
              ];
              disabled-extensions = lib.gvariant.mkEmptyArray lib.gvariant.type.string;
          };

          # --- Custom keybindings ---
          "org/gnome/settings-daemon/plugins/media-keys" = {
          custom-keybindings = [
              "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0/"
          ];
          };

          "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/custom0" = {
          name = "Terminal";
          command = "kitty";
          binding = "<Ctrl><Alt>T";
          };

          # --- Window manager ---
          "org/gnome/desktop/wm/keybindings" = {
          move-to-workspace-left  = ["<Shift><Alt>x"];
          move-to-workspace-right = ["<Shift><Alt>c"];
          switch-to-workspace-right = ["<Alt>c"];
          switch-to-workspace-left  = ["<Alt>x"];

          switch-applications = lib.gvariant.mkEmptyArray  lib.gvariant.type.string;
          switch-applications-backward = lib.gvariant.mkEmptyArray  lib.gvariant.type.string;

          switch-group = lib.gvariant.mkEmptyArray  lib.gvariant.type.string;
          switch-group-backward = lib.gvariant.mkEmptyArray  lib.gvariant.type.string;

          switch-windows = [ "<Alt>Tab" ];
          switch-windows-backward = [ "<Shift><Alt>Tab" ];
          };

          "org/gnome/shell/keybindings" = {
              toggle-message-tray = lib.gvariant.mkEmptyArray  lib.gvariant.type.string;
          };

          # --- Touchpad ---
          "org/gnome/desktop/peripherals/touchpad" = {
          click-method = "areas";
          two-finger-scrolling-enabled = true;
          };

          # --- Night light ---
          "org/gnome/settings-daemon/plugins/color" = {
          night-light-enabled = true;
          night-light-schedule-automatic = false;
          night-light-schedule-from = 0.0;
          night-light-schedule-to = 0.0;
          night-light-temperature = lib.gvariant.mkUint32 3526;
          };
          
          "org/gnome/settings-daemon/plugins/power" = {
            sleep-inactive-battery-type = "suspend";
            sleep-inactive-ac-type = "suspend";
            idle-dim = true;
          };

          # --- App switcher ---
          "org/gnome/shell/app-switcher" = {
          current-workspace-only = true;
          };

          # --- Workspaces ---
          "org/gnome/desktop/wm/preferences" = {
          num-workspaces = lib.gvariant.mkInt32 3;
          };

          "org/gnome/mutter" = {
          dynamic-workspaces = false;
          workspaces-only-on-primary = false;
          attach-modal-dialogs = false;
          focus-new-windows = "smart";
          focus-change-on-pointer-rest = false;
          focus-on-map = true;
          focus-mode = "click";
          action-double-click-titlebar = "toggle-maximize";
          };

          "org/gnome/desktop/interface" = {
            enable-hot-corners = false;
          };
          "org/gnome/desktop/session" = {
            idle-delay = lib.gvariant.mkUint32 300;
          };
          "org/gnome/desktop/screensaver" = {
            lock-enabled = true;
          };
        };
      }
    ];
  };  
}
