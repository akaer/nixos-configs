{ ... }:
{
  imports = [
    ./hardware-configuration.nix
    ../../modules/common.nix
  ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.initrd.luks.devices."luks-3c7432fe-2f6c-484c-95ee-67da8afaf55b" = {
    device = "/dev/disk/by-uuid/3c7432fe-2f6c-484c-95ee-67da8afaf55b";
    allowDiscards = true; # Allow TRIM commands for SSDs
  };

  networking.hostName = "nuc10";

  hardware.bluetooth.enable = false;
  hardware.bluetooth.powerOnBoot = false;

  age.secrets.claude-env = {
    file = ./secrets/claude-env.age;
    owner = "andrer";
    group = "users";
    mode = "0400";
  };
}
