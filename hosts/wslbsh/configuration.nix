{ config, inputs, ... }:

#> nixosConfigurations.TT-WCN13114.config
{
  nixpkgs.hostPlatform = "x86_64-linux";
  system.stateVersion = "26.05";

  imports =
    with inputs;
    with self.nixosModules;
    [
      nixos-wsl.nixosModules.default

      audio
      desktopEnvironment-umbriel
      development
      documentation
      fonts
      home-manager
      hostName
      locale
      locate
      nix
      shell-fish
      stylix
      sudo
      systemd
      time
      user-root
    ];

  wsl = {
    enable = true;
    useWindowsDriver = true;
    docker-desktop.enable = true;
    startMenuLaunchers = true;
  };
  security.sudo-rs.wheelNeedsPassword = false;

  # Fix "Failed to start the systemd user session for 'nixos'".
  users.users.${config.wsl.defaultUser}.linger = true;

  # WSL Settings > Network > Mode > "mirrored" needed
  networking.proxy = {
    httpProxy = "http://127.0.0.1:3128";
    httpsProxy = "http://127.0.0.1:3128";
    noProxy = "127.0.0.1,::1,localhost,127.*,10.*,172.*,192.168.50.1,.bshg.com,.bosch.com";
  };

  fileSystems = {
    "/mnt/f" = {
      device = "F:";
      fsType = "drvfs";
      noCheck = true;
      options = [
        "_netdev"
        "defaults"
        "noauto"
        "users"
        "x-mount.mkdir"
        "x-systemd.automount"
      ];
    };
    "/mnt/u" = {
      device = "U:";
      fsType = "drvfs";
      noCheck = true;
      options = [
        "_netdev"
        "defaults"
        "noauto"
        "users"
        "x-mount.mkdir"
        "x-systemd.automount"
      ];
    };
  };
}
