# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running 'nixos-help').

{
  config,
  pkgs,
  unstable,
  inputs,
  ...
}:

{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix
  ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Swap on /dev/sda3 (LUKS, opened with a key file from initrd).
  # The container UUID is f598a379-... ; the previously configured
  # 9ada3389-... no longer exists, which is why swap never activated.
  boot.initrd.luks.devices."swap" = {
    device = "/dev/disk/by-uuid/f598a379-86e6-4493-80e0-b618a5cab18b";
    keyFile = "/etc/nixos/secrets/swap.key";
  };
  boot.initrd.secrets."/etc/nixos/secrets/swap.key" = /etc/nixos/secrets/swap.key;

  # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];

    # Бинарный кэш Noctalia (используется Cachix-веткой флейка).
    extra-substituters = [ "https://noctalia.cachix.org" ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
  };

  networking.hostName = "nixos";

  # Enable networking
  networking.networkmanager.enable = true;

  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --cmd sway";
        user = "greeter";
      };
    };
  };

  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
  };

  # Set your time zone.
  time.timeZone = "Europe/Kaliningrad";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "ru_RU.UTF-8";
    LC_IDENTIFICATION = "ru_RU.UTF-8";
    LC_MEASUREMENT = "ru_RU.UTF-8";
    LC_MONETARY = "ru_RU.UTF-8";
    LC_NAME = "ru_RU.UTF-8";
    LC_NUMERIC = "ru_RU.UTF-8";
    LC_PAPER = "ru_RU.UTF-8";
    LC_TELEPHONE = "ru_RU.UTF-8";
    LC_TIME = "ru_RU.UTF-8";
  };

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  programs.zsh.enable = true;

  # Define a user account.
  users.users.occupiednine220 = {
    isNormalUser = true;
    description = "Kirill";
    extraGroups = [
      "networkmanager"
      "wheel"
      "docker"
      "libvirtd"
      "input"
      "gamemode"
    ];
    shell = pkgs.zsh;
  };

  # Allow unfree packages
  nixpkgs.config = {
    allowUnfree = true;
  };

  services.system-config-printer.enable = true;
  services.printing = {
    enable = true;
    drivers = with pkgs; [
      epson-escpr2
      epson-escpr
    ];
  };

  programs.gamemode.enable = true;

  programs.throne = {
    enable = true;
    tunMode.enable = true;
  };

  virtualisation.docker = {
    enable = true;
    daemon.settings = {
      dns = [
        "1.1.1.1"
        "9.9.9.9"
      ];
    };
  };

  programs.nix-ld.enable = true;

  services.gvfs.enable = true;

  xdg.portal.wlr.settings.screencast = {
    chooser_type = "dmenu";
    chooser_cmd = "${pkgs.lib.getExe config.home-manager.users.occupiednine220.programs.noctalia.package} dmenu -p 'Select a source to share:'";
  };

  services.dbus.enable = true;
  services.netbird.enable = true;
  fileSystems."/mnt/disk1" = {
    device = "/dev/disk/by-uuid/d8619da3-b34b-4391-a7b1-479a0ade0fda";
    fsType = "ext4";
  };

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken.
  system.stateVersion = "26.11";

  services.sshd.enable = true;

  networking.firewall.allowedTCPPorts = [ 11434 ];

  hardware.uinput.enable = true;
  networking.firewall.allowedTCPPortRanges = [
    {
      from = 1714;
      to = 1764;
    }
  ];
  networking.firewall.allowedUDPPortRanges = [
    {
      from = 1714;
      to = 1764;
    }
  ];

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 5d";
  };

}
