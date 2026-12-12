{
  pkgs,
  ...
}:
{
  imports = [
    ./hardware-configuration.nix
    ../../modules/common.nix
  ];

  age.identityPaths = [
    "/home/andrer/.config/age/host.key"
    "/home/andrer/.config/age/user.key"
  ];

  # systemd-boot is disabled; GRUB2 with the Catppuccin theme is the managed
  # loader. The old systemd-boot firmware entry is removed separately.
  boot.loader.systemd-boot.enable = false;

  boot.loader.grub.enable = true;
  boot.loader.grub.device = "nodev";
  boot.loader.grub.copyKernels = true;
  boot.loader.grub.configurationLimit = 10;
  boot.loader.timeout = 20;
  boot.loader.grub.efiSupport = true;
  boot.loader.grub.enableCryptodisk = true;
  boot.loader.grub.theme = "${pkgs.catppuccin-grub}";
  boot.loader.efi.efiSysMountPoint = "/boot";
  boot.loader.efi.canTouchEfiVariables = true;

  boot.loader.grub.extraEntries = ''
    menuentry "Reboot" {
        reboot
    }
    menuentry "Poweroff" {
        halt
    }
  '';

  boot.initrd.luks.devices."luks-3c7432fe-2f6c-484c-95ee-67da8afaf55b" = {
    device = "/dev/disk/by-uuid/3c7432fe-2f6c-484c-95ee-67da8afaf55b";
    allowDiscards = true; # Allow TRIM commands for SSDs
  };

  networking.hostName = "nuc10";

  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;

  age.secrets.claude-env = {
    file = ./secrets/claude-env.age;
    owner = "andrer";
    group = "users";
    mode = "0400";
  };

  age.secrets.smb-scan = {
    file = ./secrets/smb-scan.age;
    owner = "root";
    group = "root";
    mode = "0400";
  };

  age.secrets.smb-nas = {
    file = ./secrets/smb-nas.age;
    owner = "root";
    group = "root";
    mode = "0400";
  };

  age.secrets.smb-unterhaltung = {
    file = ./secrets/smb-unterhaltung.age;
    owner = "root";
    group = "root";
    mode = "0400";
  };
}
