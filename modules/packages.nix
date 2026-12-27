{
  pkgs,
  agenix,
  unstable,
  ...
}:
{
  # System profile: only packages needed by boot, hardware, services and
  # non-graphical system tooling. User applications live in
  # modules/home/packages.nix.
  environment.systemPackages = with pkgs; [
    age
    agenix.packages.${pkgs.stdenv.hostPlatform.system}.default # ryantm agenix CLI
    bluez
    cifs-utils # Tools for managing Linux CIFS client filesystems
    docker_29
    docker-buildx
    docker-compose
    efibootmgr # Manage UEFI boot entries
    exfatprogs # exFAT filesystem userspace utilities
    gnome-themes-extra
    gst_all_1.gst-libav # GStreamer plugin wrapping FFmpeg/libav for broad codec support
    gst_all_1.gst-plugins-bad # Experimental or less maintained plugins, still open-source (e.g. newer formats)
    gst_all_1.gst-plugins-base # Core set of essential GStreamer plugins (e.g. Ogg, Theora, Vorbis)
    gst_all_1.gst-plugins-good # Well-supported plugins under good licensing (e.g. Matroska, FLAC, RTP)
    gst_all_1.gst-plugins-ugly # Plugins with potential licensing or patent issues (e.g. MP3, MPEG-2)
    hunspell
    hunspellDicts.de_DE
    hyphenDicts.de_DE
    linux-firmware
    logitech-udev-rules # Linux devices manager for the Logitech Unifying Receiver
    logrotate # Required for rotating logs and automatic updates
    mfcl3770cdwcupswrapper
    mfcl3770cdwlpr # Brother MFCL3770CDW driver
    microcode-intel # Microcode for Intel processors
    nixfmt # Nixfmt is the official formatter for Nix language code
    nixfmt-tree # Official Nix formatter zero-setup starter using treefmt
    nordic # Nordic GTK theme
    ntfs3g # Read/write NTFS (Windows) drives
    papirus-nord
    sane-backends
    tailscale # Node agent for Tailscale, a mesh VPN built on WireGuard
    tshark # Powerful network protocol analyzer
    unstable.cutterPlugins.rz-ghidra # Deep ghidra decompiler and sleigh disassembler integration for rizin
    unstable.rizinPlugins.rz-ghidra # Deep ghidra decompiler and sleigh disassembler integration for rizin
    usbmuxd # Daemon to multiplex connections to iOS devices
    wireguard-tools
    wireless-regdb
    xdg-desktop-portal-gtk # Desktop integration portals for sandboxed apps
    xdg-user-dirs # Tool to help manage well known user directories
    xdg-utils # Desktop environment integration (e.g., `xdg-open`)
  ];

  fonts.enableDefaultPackages = true;
}
