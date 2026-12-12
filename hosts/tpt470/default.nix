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

  boot.initrd.luks.devices."luks-41c487f2-f414-43f2-be0b-b0590f069bdf" = {
    device = "/dev/disk/by-uuid/41c487f2-f414-43f2-be0b-b0590f069bdf";
    allowDiscards = true; # Allow TRIM commands for SSDs
  };

  boot.loader.grub.enable = true; # Enable GRUB as the bootloader
  boot.loader.grub.device = "nodev"; # Install GRUB on the EFI system partition
  boot.loader.grub.copyKernels = true; # Activate automatic copying of kernel files
  boot.loader.grub.configurationLimit = 10; # Keep /boot from filling up
  boot.loader.timeout = 20; # Show the GRUB menu for 20 seconds
  boot.loader.grub.efiSupport = true; # Enable EFI support for GRUB
  boot.loader.grub.enableCryptodisk = true; # Enable GRUB support for encrypted disks
  boot.loader.grub.theme = "${pkgs.catppuccin-grub}";
  boot.loader.efi.efiSysMountPoint = "/boot"; # Mount point of the EFI system partition
  boot.loader.efi.canTouchEfiVariables = true; # Allow GRUB to modify EFI variables for boot entry management

  boot.loader.grub.extraEntries = ''
    menuentry "Reboot" {
        reboot
    }
    menuentry "Poweroff" {
        halt
    }
  '';

  networking.hostName = "tpt470";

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
