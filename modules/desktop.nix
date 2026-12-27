{
  lib,
  pkgs,
  isLaptop,
  ...
}:
{
  programs.dconf.enable = true;
  programs.i3lock.enable = true;

  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  services.blueman.enable = true;
  services.printing.enable = true;
  services.gvfs.enable = true;

  services.illum.enable = lib.mkIf isLaptop true; # Laptop backlight keys
  # cpupower-gui 1.0.0 is broken with Python 3.14: its `config apply`
  # subcommand passes action="store_true" for a positional argument, so the boot
  # unit fails and makes `nixos-rebuild switch` exit with status 4. TLP already
  # manages the CPU governor, so disable the boot/user units.
  services.cpupower-gui.enable = false;

  # Enable touchpad support (enabled default in most desktopManager).
  services.libinput.enable = true;
  services.udisks2.enable = true;

  services.pipewire = {
    enable = true;
    pulse.enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
  };

  services.tlp = lib.mkIf isLaptop {
    enable = true;
    settings = {
      CPU_SCALING_GOVERNOR_ON_AC = "performance";
      CPU_SCALING_GOVERNOR_ON_BAT = "powersave";

      # Modern AMD/Intel CPU energy profiles
      CPU_ENERGY_PERF_POLICY_ON_AC = "performance";
      CPU_ENERGY_PERF_POLICY_ON_BAT = "power";

      # Help your CPU drop into deeper sleep states on battery
      PLATFORM_PROFILE_ON_AC = "performance";
      PLATFORM_PROFILE_ON_BAT = "low-power";
    };
  };

  security.rtkit.enable = true;
  security.polkit.enable = true;

  services.xserver = {
    enable = true;
    xkb = {
      layout = "de";
      variant = "";
      options = "eurosign:e,terminate:ctrl_alt_bksp";
    };
    windowManager.i3 = {
      enable = true;
      extraPackages = with pkgs; [
        dmenu
        rofi
        papirus-nord
        i3lock
        i3blocks
        i3status-rust
      ];
    };
    displayManager.lightdm = {
      enable = true;
      greeters.gtk = {
        enable = true;
        theme.package = pkgs.nordic;
        theme.name = "Nordic";
      };
      extraConfig = ''
        logind-check-graphical=true
      '';
    };
  };

  services.displayManager.autoLogin.enable = true;
  services.displayManager.autoLogin.user = "andrer";
  services.displayManager.logToFile = true;
}
