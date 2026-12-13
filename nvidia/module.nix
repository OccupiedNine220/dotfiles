{ config, ... }:
{
  hardware.graphics.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ];

  environment.sessionVariables = {
    LIBVA_DRIVER_NAME = "nvidia";
    __GLX_VENDOR_LIBRARY_NAME = "nvidia";
    GBM_BACKEND = "nvidia-drm";
    NVD_BACKEND = "direct";
    # Аппаратный курсор на NVIDIA 595 даёт чёрный кадр при клике,
    # поэтому software-курсор (тормоза ввода лечил не он, а hide_cursor).
    WLR_NO_HARDWARE_CURSORS = "1";
  };

  nix.settings = {
    substituters = [ "https://cache.nixos-cuda.org" ];
    trusted-public-keys = [
      "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="
    ];
  };

  nixpkgs.config.cudaSupport = true;

  # Sway/SwayFX на проприетарном NVIDIA требует этот флаг.
  programs.sway.extraOptions = [ "--unsupported-gpu" ];

  boot.kernelParams = [
    "nvidia.NVreg_PreserveVideoMemoryAllocations=1"
    "nvidia.NVreg_TemporaryFilePath=/var/tmp"
  ];

  hardware.nvidia = {
    open = false;
    modesetting.enable = true;
    nvidiaSettings = true;
    powerManagement.enable = true;

    package = config.boot.kernelPackages.callPackage ./package.nix { };
  };

  hardware.nvidia-container-toolkit.enable = true;
}
