{
  pkgs,
  overlays,
  isLaptop,
  wifiDevice,
  unstable,
  agenix,
  config,
  ...
}:
let
  uid = toString config.users.users.andrer.uid;
  gid = toString config.ids.gids.users;
in
{
  # The Linux kernel to use
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # Delete all files in /tmp during boot
  boot.tmp.cleanOnBoot = true;

  # quite - Don't show terminal output unless an error occurs
  # splash - Show splash screen theme (if available)
  # pti on/off - Enable/disable Page Table Isolation (PTI).
  #              Protects from attacks on the shared user/kernel address space,
  #              but with a cost of a little perfomance overhead
  boot.kernelParams = [
    "quiet"
    "splash"
  ];

  boot.kernel.sysctl = {
    "kernel.dmesg_restrict" = 1; # Restrict access to kernel logs for non-root users (for security)
    # Needed for running SAP in Docker
    "fs.file-max" = 20000000; # Maximum number of open file descriptors (for applications that require many files, e.g., databases, web servers)
    "fs.aio-max-nr" = 4194304; # Maximum number of allowed concurrent asynchronous I/O operations (for applications that use async I/O, e.g., databases, web servers)
    "vm.max_map_count" = 2147483647; # Maximum number of memory map areas a process may have (for applications that use many memory mappings, e.g., databases, web servers)
    "net.ipv4.tcp_syncookies" = 1;
    "vm.swappiness" = 10;
  };

  # All Kernel Messages with a log level smaller
  # than this setting will be printed to the console
  boot.consoleLogLevel = 3;

  hardware = {
    alsa.enablePersistence = true;
    cpu.intel.updateMicrocode = true;
    enableRedistributableFirmware = true;
    logitech.wireless.enable = true;
    graphics.enable32Bit = true;
    graphics.enable = true;
    i2c.enable = true;
    sane.enable = true;
  };

  fileSystems."/".options = [
    "noatime"
    "nodiratime"
  ];

  fileSystems."/mnt/scan" = {
    device = "//fritte1.fritz.box/scan";
    fsType = "cifs";
    options =
      let
        # this line prevents hanging on network split
        automount_opts = "x-systemd.automount,noauto,x-systemd.idle-timeout=60,x-systemd.device-timeout=5s,x-systemd.mount-timeout=5s,uid=${uid},gid=${gid},forceuid,forcegid,noserverino,vers=3.11";
      in
      [ "${automount_opts},credentials=/run/agenix/smb-scan" ];
  };

  fileSystems."/mnt/backup" = {
    device = "//nas.fritz.box/Backup";
    fsType = "cifs";
    options =
      let
        # this line prevents hanging on network split
        automount_opts = "x-systemd.automount,noauto,x-systemd.idle-timeout=60,x-systemd.device-timeout=5s,x-systemd.mount-timeout=5s,uid=${uid},gid=${gid},forceuid,forcegid";
      in
      [ "${automount_opts},credentials=/run/agenix/smb-nas" ];
  };

  fileSystems."/mnt/dokumente" = {
    device = "//nas.fritz.box/Dokumente";
    fsType = "cifs";
    options =
      let
        # this line prevents hanging on network split
        automount_opts = "x-systemd.automount,noauto,x-systemd.idle-timeout=60,x-systemd.device-timeout=5s,x-systemd.mount-timeout=5s,uid=${uid},gid=${gid},forceuid,forcegid";
      in
      [ "${automount_opts},credentials=/run/agenix/smb-nas" ];
  };

  fileSystems."/mnt/photo" = {
    device = "//nas.fritz.box/photo";
    fsType = "cifs";
    options =
      let
        # this line prevents hanging on network split
        automount_opts = "x-systemd.automount,noauto,x-systemd.idle-timeout=60,x-systemd.device-timeout=5s,x-systemd.mount-timeout=5s,uid=${uid},gid=${gid},forceuid,forcegid";
      in
      [ "${automount_opts},credentials=/run/agenix/smb-nas" ];
  };

  fileSystems."/mnt/video" = {
    device = "//nas.fritz.box/video";
    fsType = "cifs";
    options =
      let
        # this line prevents hanging on network split
        automount_opts = "x-systemd.automount,noauto,x-systemd.idle-timeout=60,x-systemd.device-timeout=5s,x-systemd.mount-timeout=5s,uid=${uid},gid=${gid},forceuid,forcegid";
      in
      [ "${automount_opts},credentials=/run/agenix/smb-nas" ];
  };

  fileSystems."/mnt/unterhaltung" = {
    device = "//nas.fritz.box/unterhaltung";
    fsType = "cifs";
    options =
      let
        # this line prevents hanging on network split
        automount_opts = "x-systemd.automount,noauto,x-systemd.idle-timeout=60,x-systemd.device-timeout=5s,x-systemd.mount-timeout=5s,uid=${uid},gid=${gid},forceuid,forcegid";
      in
      [ "${automount_opts},credentials=/run/agenix/smb-unterhaltung" ];
  };

  # Set your time zone.
  time.timeZone = "Europe/Berlin";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "de_DE.UTF-8";
    LC_IDENTIFICATION = "de_DE.UTF-8";
    LC_MEASUREMENT = "de_DE.UTF-8";
    LC_MONETARY = "de_DE.UTF-8";
    LC_NAME = "de_DE.UTF-8";
    LC_NUMERIC = "de_DE.UTF-8";
    LC_PAPER = "de_DE.UTF-8";
    LC_TELEPHONE = "de_DE.UTF-8";
    LC_TIME = "de_DE.UTF-8";
  };

  console = {
    font = "Lat2-Terminus16";
    keyMap = "de";
    colors = [
      "2e3440"
      "bf616a"
      "a3be8c"
      "d08770"
      "81a1c1"
      "b48ead"
      "88c0d0"
      "8fbcbb"
      "3b4252"
      "bf616a"
      "5e81ac"
      "8fbcbb"
      "8fbcbb"
      "434c5e"
      "d8dee9"
      "ebcb8b"
    ]; # blue red green orange light-blue pink cyan? light-pink(turquoise)? polar-night2 deepred teal lessteal purple grey
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # Home Manager installs its profile via `nix profile`.
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  nixpkgs.overlays = overlays.stable;

  nix.gc = {
    automatic = true;
    options = "--delete-older-than 14d";
  };

  nix.optimise.automatic = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.andrer = {
    isNormalUser = true;
    uid = 1000;
    group = "users";
    description = "André Raabe";
    extraGroups = [
      "audio"
      "dialout" # Allows access to serial ports (e.g., `/dev/ttyS*`, `/dev/ttyUSB*`), which is useful for serial communication and development
      "docker"
      "i2c"
      "input"
      "lp"
      "networkmanager"
      "scanner"
      "vboxusers"
      "video"
      "wheel"
      "wireshark"
    ];
  };

  home-manager.useGlobalPkgs = true;
  home-manager.backupFileExtension = "backup";
  home-manager.extraSpecialArgs = {
    inherit
      isLaptop
      wifiDevice
      unstable
      agenix
      ;
  };
  home-manager.users.andrer = import ./home;

  services.fstrim.enable = true;
  services.fwupd.enable = true;
  services.usbmuxd.enable = true;
  services.dbus.enable = true;

  programs.nix-ld.enable = true;
  programs.ssh.startAgent = true;

  # nix-index-database replaces the nixpkgs programs.sqlite, so wire a small
  # command-not-found handler that queries nix-locate.
  programs.bash.interactiveShellInit = ''
    command_not_found_handle() {
      local cmd="$1"
      if command -v nix-locate >/dev/null 2>&1; then
        local matches
        matches=$(nix-locate --minimal --whole-name "bin/$cmd" 2>/dev/null | head -n 10)
        if [ -n "$matches" ]; then
          echo "The program '$cmd' is not in your PATH. It is provided by:" >&2
          printf '  %s\n' $matches >&2
        fi
      fi
      return 127
    }
  '';

  environment.variables = {
    EDITOR = "vim";
    TERMINAL = "ghostty";
    BROWSER = "firefox";
    DEFAULT_BROWSER = "firefox";
    NIXPKGS_ALLOW_UNFREE = 1;
    GTK_THEME = "Nordic";
    # Better font rendering in Java applications.
    _JAVA_OPTIONS = "-Dawt.useSystemAAFontSettings=lcd";
    # Privacy
    DOTNET_CLI_TELEMETRY_OPTOUT = 1;
    DOTNET_EnableDiagnostics = 0;
    DOTNET_TELEMETRY_OPTOUT = 1;
    POWERSHELL_CLI_TELEMETRY_OPTOUT = 1;
    POWERSHELL_TELEMETRY_OPTOUT = 1;
    POWERSHELL_UPDATECHECK = "Off";
    POWERSHELL_UPDATECHECK_OPTOUT = 1;
    DOTNET_NOLOGO = "true";
  };

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.11"; # Did you read the comment?
}
