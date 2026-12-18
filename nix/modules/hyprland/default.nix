{
  pkgs,
  lib,
  config,
  ...
}: let
in {
  nix.settings = {
    substituters = ["https://hyprland.cachix.org"];
    trusted-public-keys = ["hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="];
  };
  services.gnome.at-spi2-core.enable = true;

  home-manager.users.${config.username} = {
    home.sessionVariables.NIXOS_OZONE_WL = "1";
    home.packages = [
      pkgs.qt6.qtimageformats
    ];

    wayland.windowManager.hyprland = {
      enable = true;
      portalPackage = pkgs.xdg-desktop-portal-hyprland;

      configType = "lua";

      extraLuaFiles = {
        "binds" = {content = ./config/lua/keybinds.lua;};
        "env" = {content = ./config/lua/env.lua;};
        "execs" = {content = ./config/lua/execs.lua;};
        "general" = {content = ./config/lua/general.lua;};
        "monitors" = {content = config.hyprland.monitors;};
        "ui.colors" = {content = ./config/lua/colors.lua;};
        "ui.rules" = {content = ./config/lua/rules.lua;};
      };

      xdph.settings = {
        screencopy = {
          cursor_mode = 2;
          max_fps = 0;
        };
      };
    };

    dconf.enable = true;

    gtk.gtk4 = {
      enable = true;
      theme = {
        name = "Adwaita";
      };
      iconTheme = {
        name = "Adwaita";
      };

      colorScheme = "dark";
    };

    xdg.portal = {
      enable = true;
      xdgOpenUsePortal = true;
      extraPortals = [
        pkgs.xdg-desktop-portal-hyprland
        pkgs.xdg-desktop-portal-gtk
      ];

      config.common.default = ["hyprland" "gtk"];
    };

    xdg.desktopEntries.yazi = {
      name = "Yazi";
      exec = "ghostty -e ${pkgs.yazi}/bin/yazi";
    };

    xdg.mimeApps = {
      enable = true;
      defaultApplications = {
        "inode/directory" = "yazi.desktop";
        "x-scheme-handler/mailto" = "userapp-Thunderbird-46CN52.desktop";
        "message/rfc822" = "userapp-Thunderbird-46CN52.desktop";
        "x-scheme-handler/mid" = "userapp-Thunderbird-46CN52.desktop";
        "x-scheme-handler/webcal" = "userapp-Thunderbird-6PPM52.desktop";
        "text/calendar" = "userapp-Thunderbird-6PPM52.desktop";
        "application/x-extension-ics" = "userapp-Thunderbird-6PPM52.desktop";
        "x-scheme-handler/webcals" = "userapp-Thunderbird-6PPM52.desktop";
        "text/html" = "firefox.desktop";
        "x-scheme-handler/http" = "firefox.desktop";
        "x-scheme-handler/https" = "firefox.desktop";
        "x-scheme-handler/about" = "firefox.desktop";
        "x-scheme-handler/unknown" = "firefox.desktop";
      };
    };

    systemd.user.services."hyprportal" = {
      Unit = {
        Description = "run hyprland desktop portal";
        Before = ["xdg-desktop-portal.service"];
      };
      Install = {
        WantedBy = ["xdg-desktop-portal.service"];
      };
      Service = {
        ExecStart = "${pkgs.xdg-desktop-portal-hyprland}/libexec/xdg-desktop-portal-hyprland";
      };
    };
  };

  # Set session variables
  environment.variables = {
    XDG_CURRENT_DESKTOP = "Hyprland";
    XDG_SESSION_TYPE = "wayland";
  };

  environment.sessionVariables = lib.mkForce {
    XDG_CACHE_HOME = "$HOME/.cache";
    XDG_CONFIG_HOME = "$HOME/.config";
    XDG_DATA_DIRS = "/usr/local/share/:/usr/share/";
    XDG_DATA_HOME = "$HOME/.local/share";
    XDG_STATE_HOME = "$HOME/.local/state";
    XDG_CURRENT_DESKTOP = "Hyprland";
    XDG_SESSION_TYPE = "wayland";
    XDG_DESKTOP_PORTAL = "xdg-desktop-portal-hyprland";

    MOZ_ENABLE_WAYLAND = "1";
    NIXOS_OZONE_WL = "1";
    T_QPA_PLATFORM = "wayland";
    GDK_BACKEND = "wayland";
    WLR_NO_HARDWARE_CURSORS = "1";
  };

  programs.hyprlock.enable = true;

  # bluetooth
  services.blueman.enable = true;

  hardware.bluetooth.settings = {
    General = {
      Experimental = true;
    };
  };

  programs.waybar = {
    enable = true;
  };

  security.polkit.enable = true;

  users.users.${config.username}.packages = [
    pkgs.awww
    pkgs.waypaper
    pkgs.dunst
    pkgs.pavucontrol
    pkgs.hyprpolkitagent

    pkgs.hyprshot

    (pkgs.yazi.override {
      _7zz = pkgs._7zz-rar;
    })
    pkgs.nwg-displays
    pkgs.ueberzugpp

    pkgs.pipewire
    pkgs.wireplumber

    pkgs.findex
  ];
}
