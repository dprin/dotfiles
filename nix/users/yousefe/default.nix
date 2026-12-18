{pkgs, ...}: let
  name = "yousefe";
  archi = pkgs.callPackage ./archi.nix {};
in {
  config = {
    gaming = true;
    username = name;
    editor = "nvim";
    hyprland = {
      monitors = ''
        hl.monitor({
            output = "desc:Sharp Corporation 0x1515",
            mode = "1920x1200@59.95",
            position = "611x1583",
            scale = 1.0,
            vrr = 0
        })
        hl.monitor({
            output = "desc:iiyama Corporation PL3480WQ 1222541000744",
            mode = "2560x1080@100.0",
            position = "310x503",
            scale = 1,
            vrr = 0
        })
      '';
    };
    programs.nix-ld.enable = true;
    programs.nix-ld.libraries = with pkgs; [
      stdenv.cc.cc
      zlib
      openssl
      curl
      sqlite
    ];

    users.users.${name} = {
      packages = [
        (pkgs.rider.overrideAttrs (old: {
          nativeBuildInputs =
            (old.nativeBuildInputs or [])
            ++ [
              pkgs.makeWrapper
            ];

          postInstall =
            (old.postInstall or "")
            + ''
              wrapProgram $out/bin/rider \
                --prefix LD_LIBRARY_PATH : ${pkgs.stdenv.cc.cc.lib}/lib
            '';
        }))

        pkgs.teams-for-linux
        pkgs.nautilus
        pkgs.yubioath-flutter
        pkgs.google-chrome
        pkgs.claude-code
        pkgs.osu-lazer
        pkgs.azure-cli

        # archi
      ];

      extraGroups = [
        "docker"
      ];
    };

    fonts.packages = [
      pkgs.corefonts
      pkgs.liberation_ttf
      pkgs.carlito
      pkgs.vista-fonts
    ];
    fonts.fontDir.enable = true;
    services.pcscd.enable = true;

    virtualisation.docker.enable = true;

    programs.virt-manager.enable = true;

    users.groups.libvirtd.members = ["yousefe"];

    virtualisation.libvirtd.enable = true;
    virtualisation.spiceUSBRedirection.enable = true;

    nixpkgs.config.permittedInsecurePackages = [
      "rider-2026.2.4"
    ];
  };

  imports = [
    ./hardware-configuration.nix
  ];
}
