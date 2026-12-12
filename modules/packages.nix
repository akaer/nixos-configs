{
  pkgs,
  unstable,
  agenix,
  ...
}:
{
  environment.systemPackages = with pkgs; [
    _7zz
    acpi
    agenix.packages.${pkgs.stdenv.hostPlatform.system}.default # ryantm agenix CLI
    age
    alacritty
    alsa-tools # ALSA utilities for audio configuration and troubleshooting (e.g., `alsamixer`, `amixer`, `speaker-test`)
    anki
    arandr
    arduino-ide # Open-source electronics prototyping platform
    ausweisapp
    apktool # Tool for reverse engineering Android apk files
    azure-cli
    bat
    bc
    binutils
    binwalk # Firmware Analysis Tool
    bitwarden-cli # Secure and free password manager for all of your devices
    blobby # Blobby volleyball game
    bluez
    bluez-tools
    bridge-utils # Userspace tool to configure linux bridges (deprecated in favour or iproute2)
    btop
    camset # GUI for Video4Linux adjustments of webcams
    chameleon-cli # Command line interface for Chameleon Ultra
    chawan # Lightweight and featureful terminal web browser
    cifs-utils # Tools for managing Linux CIFS client filesystems
    (symlinkJoin {
      name = "claude-code-openrouter";
      paths = [ claude-code ];
      nativeBuildInputs = [ makeWrapper ];
      postBuild = ''
        wrapProgram $out/bin/claude \
          --run '[ -r /run/agenix/claude-env ] && { set -a; . /run/agenix/claude-env; set +a; }'
      '';
    })
    colordiff
    coreutils
    cpufetch # Terminal CPU info
    cpupower-gui # Change the frequency limits of your cpu and its governor
    croc # Terminal file transfer
    curl
    curlie # Terminal HTTP client
    unstable.cutterPlugins.rz-ghidra # Deep ghidra decompiler and sleigh disassembler integration for rizin
    dbeaver-bin
    dconf
    ddcui # Graphical user interface for ddcutil - control monitor settings
    ddcutil # Query and change Linux monitor settings using DDC/CI and USB
    dell-command-configure # Dell Command | Configure CLI tool for managing Dell BIOS settings from Linux
    direnv
    discord # All-in-one cross-platform voice and text chat for gamers
    dnsutils
    docker_29
    docker-buildx
    docker-compose
    dos2unix
    dotnet-sdk_10
    dunst
    dxvk # Direct3D 9/10/11 to Vulkan translation (Wine/Proton)
    efibootmgr # Manage UEFI boot entries
    elfutils
    ethtool # Utility for controlling network drivers and hardware
    exfatprogs # exFAT filesystem userspace utilities
    fastfetch # Actively maintained, feature-rich and performance oriented, neofetch like system information tool
    feh # Light-weight image viewer
    ffmpeg-full # Complete FFmpeg suite for audio/video encoding, decoding, transcoding, and streaming
    file # Terminal file info
    filezilla
    flameshot
    frogmouth # Terminal markdown viewer
    fzf # Command-line fuzzy finder for files, command history, processes, and more, with interactive preview and multi-select capabilities
    unstable.ghidra-extensions.findcrypt # Ghidra analysis plugin to locate cryptographic constants
    unstable.ghidra-extensions.ghidra-delinker-extension # Ghidra extension for delinking executables back to object files
    unstable.ghidra-extensions.ghidra-firmware-utils # Ghidra utilities for analyzing PC firmware
    unstable.ghidra-extensions.ghidra-golanganalyzerextension # Facilitates the analysis of Golang binaries using Ghidra
    unstable.ghidra-extensions.ghidraninja-ghidra-scripts # Scripts for the Ghidra software reverse engineering suite
    unstable.ghidra-extensions.gnudisassembler # Leverage the binutils disassembler capabilities for various processors
    unstable.ghidra-extensions.lightkeeper # Port of the Lighthouse plugin to GHIDRA
    unstable.ghidra-extensions.machinelearning # Finds functions using ML
    unstable.ghidra # Software reverse engineering (SRE) suite of tools
    ghostty # Terminal emulator with a focus on performance and simplicity, written in Rust
    gimp3-with-plugins # GNU Image Manipulation Program
    girouette # Modern Unix weather
    gitFull # Version control system for tracking changes in source code during software development
    github-cli # GitHub CLI tool
    github-desktop # GUI for managing Git and GitHub
    github-mcp-server # GitHub's official MCP Server
    git-lfs # Git extension for versioning large files (e.g., media assets, datasets) by storing them outside the main repository
    gittyup # Terminal Git client with a focus on simplicity and speed, written in Rust
    gitui # Blazing fast terminal-ui for Git written in Rust
    glow # Terminal Markdown viewer
    gnome-themes-extra
    gnumake # Tool to control the generation of non-source files from sources
    gparted # Graphical disk partitioning tool
    gst_all_1.gst-libav # GStreamer plugin wrapping FFmpeg/libav for broad codec support
    gst_all_1.gst-plugins-bad # Experimental or less maintained plugins, still open-source (e.g. newer formats)
    gst_all_1.gst-plugins-base # Core set of essential GStreamer plugins (e.g. Ogg, Theora, Vorbis)
    gst_all_1.gst-plugins-good # Well-supported plugins under good licensing (e.g. Matroska, FLAC, RTP)
    gst_all_1.gst-plugins-ugly # Plugins with potential licensing or patent issues (e.g. MP3, MPEG-2)
    guvcview # Simple interface for devices supported by the linux UVC driver
    gxmessage # Graphical message box utility for X11, similar to `zenity` or `kdialog`, allowing you to display simple dialog boxes from shell scripts or the command line
    hexedit # View and edit files in hexadecimal or in ASCII
    hextazy # TUI hexeditor in Rust with colored bytes
    hopper # MacOS and Linux Disassembler
    htop # Interactive system monitor (like a better 'top')
    httpie # Terminal HTTP client
    hueadm # Terminal Philips Hue client
    hunspell
    hunspellDicts.de_DE
    hyphenDicts.de_DE
    i7z # Better i7 (and now i3, i5) reporting tool for Linux
    ifuse # optional, to mount using 'ifuse'
    ifwifi # Terminal Wi-Fi manager for NetworkManager, allowing you to connect to and manage Wi-Fi networks from the command line
    illum # Daemon that wires button presses to screen backlight level
    ilspycmd # Tool for decompiling .NET assemblies and generating portable PDBs
    imagemagick # Powerful image manipulation tool (for converting, resizing, and editing images)
    imhex # Hex Editor for Reverse Engineers, Programmers and people who value their retinas when working at 3 AM
    inetutils # Collection of common network programs
    inotify-tools
    iotop-c # Terminal I/O monitor with a top-like interface, written in C for better performance and lower resource usage compared to the original Python version
    iproute2 # Collection of utilities for controlling TCP/IP networking and traffic control in Linux
    iptables # Program to configure the Linux IP packet filtering ruleset
    jadx # Dex to Java decompiler
    javaPackages.compiler.temurin-bin.jdk-21
    jdk # Open-source Java Development Kit
    joplin-cli # Command-line interface for Joplin, allowing you to manage your notes and notebooks from the terminal, with support for synchronization and encryption
    joplin-desktop # Open-source note-taking and to-do application with markdown support, synchronization, and end-to-end encryption
    jpegoptim # Optimize JPEG files
    jq
    keychain # Manage SSH and GPG keys in a convenient and secure manner
    killall # Stop running processes by name
    lazydocker # Simple terminal UI for both docker and docker-compose
    lazygit # Simple terminal UI for git commands
    lazyjournal # TUI for journalctl, file system logs, as well as Docker and Podman containers
    lazysql # Cross-platform TUI database management tool written in Go
    libaom # AOMedia Video 1 (AV1) codec library
    libexif # EXIF metadata support (extract metadata like camera info and timestamps)
    libimobiledevice # Library to communicate with iOS devices (for tools like `ideviceinfo` and `idevicesyslog`)
    libjpeg # JPEG image support (commonly used format)
    libnotify
    libpng # PNG image support (including transparent images)
    libraw # RAW image format support (for images from digital cameras)
    libreoffice
    librewolf # Fork of Firefox, focused on privacy, security and freedom
    libsecret # Library for storing and retrieving passwords and other secrets (also used by vkbasalt to store shader-repo API keys)
    libtheora # Theora video compression codec (open VP3 implementation)
    libtiff # TIFF format support (used for high-quality images and scanning)
    libv4l # Video4Linux2 (V4L2) library for video capture and output (for webcams)
    libva-utils
    libva # Video Acceleration API (VA-API) for hardware-accelerated video decoding/encoding
    libvirt
    libvpx # VP8/VP9 video codec library from Google
    libwebp # WebP format support (modern image format, often used on websites)
    libx11 # Core X11 protocol client library (aka "Xlib")
    libxext
    libxpm # X Pixmap (XPM) image file format library
    linux-firmware
    linuxPackages_latest.cpupower # Tool to examine and tune power saving features
    litecli # Terminal client for SQLite databases with autocompletion and syntax highlighting
    lm_sensors # Read CPU temperatures, fan speeds, voltages, etc.
    logitech-udev-rules # Linux devices manager for the Logitech Unifying Receiver
    logrotate # Required for rotating logs and automatic updates
    lsd # A modern replacement for 'ls' with a focus on simplicity and color, written in Rust
    lshw # Hardware lister (detailed info about hardware components)
    lxappearance
    maim # Terminal screenshot tool with support for selecting a region, window, or entire screen, and saving to file or clipboard
    man-pages # Man pages for command-line tools
    marp-cli # Terminal Markdown presenter
    mc # Midnight Commander, a powerful terminal file manager with a text user interface
    meld # Visual diff and merge tool
    mesa-demos
    mfcl3770cdwcupswrapper
    mfcl3770cdwlpr # Brother MFCL3770CDW driver
    microcode-intel # Microcode for Intel processors
    mjpg-streamer # Takes JPGs from Linux-UVC compatible webcams, filesystem or other input plugins and streams them as M-JPEG via HTTP to webbrowsers, VLC and other software
    most # Terminal pager with advanced features (e.g., multiple windows, horizontal scrolling, mouse support)
    mpv # Backend for SMPlayer.
    msbuild-structured-log-viewer # Terminal viewer for MSBuild structured log files, allowing you to analyze and debug .NET build processes
    mtr # Modern Unix `traceroute`
    mupdf # Lightweight PDF, XPS, and E-book viewer and toolkit written in portable C
    ncdu # Terminal disk usage analyzer with an ncurses interface, allowing you to easily find and manage large files and directories
    nemo-with-extensions
    net-tools # Set of tools for controlling the network subsystem in Linux (ifconfig, netstat, route, etc.)
    networkmanagerapplet # System tray applet for NetworkManager, providing a graphical interface to manage network connections and settings
    ngrok # Allows you to expose a web server running on your local machine to the internet
    nixfmt # Nixfmt is the official formatter for Nix language code
    nixfmt-tree
    nmap # Free and open source utility for network discovery and security auditing
    nodejs_26 # Event-driven I/O framework for the V8 JavaScript engine
    nordic # Nordic GTK theme
    ntfs3g # Read/write NTFS (Windows) drives
    numlockx # Allows to start X with NumLock turned on
    nvtopPackages.full # Real-time GPU monitor (NVIDIA/AMD/Intel)
    obsidian-export # Rust library and CLI to export an Obsidian vault to regular Markdown
    obsidian # Powerful knowledge base that works on top of a local folder of plain text Markdown files
    obs-studio # Powerful open-source software for video recording and live streaming
    ocrmypdf # Adds an OCR text layer to scanned PDF files, allowing them to be searched
    omnissa-horizon-client
    open-fprintd # Fprintd replacement which allows you to have your own backend as a standalone service
    openjpeg # JPEG 2000 format support (used in some PDFs, publishing, and archival)
    openssl
    optipng # Terminal PNG optimizer
    pamixer
    patchelf
    pavucontrol
    pciutils # `lspci` — list PCI devices (e.g., GPUs, Wi-Fi cards)
    pdfchain
    pdfstudioviewer
    pdftk
    platformio # Open source ecosystem for IoT development
    pngoptimizer # PNG optimizer and converter
    poppler-utils # PDF rendering library
    powershell # Powerful cross-platform (Windows, Linux, and macOS) shell and scripting language based on .NET
    powertop # Analyze power consumption on Intel-based laptops
    qbittorrent # Featureful free software BitTorrent client
    qFlipper # Cross-platform desktop tool to manage your flipper device
    remmina
    rich-cli # Terminal file previewer with support for images, PDFs, markdown, and more, using the rich library for beautiful formatting
    unstable.rizinPlugins.rz-ghidra # Deep ghidra decompiler and sleigh disassembler integration for rizin
    unstable.rizinPlugins.sigdb # Rizin FLIRT Signature Database
    unstable.rizin # UNIX-like reverse engineering framework and command-line toolset
    rofi-rbw-x11 # Rofi frontend for Bitwarden
    rpi-imager # Raspberry Pi Imaging Utility
    rsync
    rtkit
    sane-backends
    scite # Lightweight and powerful source code editor with support for many programming languages, syntax highlighting, and extensibility through Lua scripting
    scrcpy # Display and control Android devices connected via USB (or over TCP/IP)
    screenfetch
    #sequoia-sq # Command line application exposing a useful set of OpenPGP functionality for common tasks
    serie # Rich git commit graph in your terminal, like magic
    shellcheck # Shell script analysis tool
    signal-desktop # Private, simple, and secure messenger
    smplayer # A more feature-rich media player with the mpv backend, offering advanced controls and customization.
    solaar # Linux devices manager for the Logitech Unifying Receiver
    speedtest-go # Terminal speedtest.net
    sqlcl # Oracle SQL Developer Command Line
    sqlcmd # Microsoft SQL Server command-line tool
    sqlite # Command-line interface for SQLite databases
    sq # Swiss army knife for data
    sshfs # FUSE-based filesystem that allows remote filesystems to be mounted over SSH
    steam-run # Wrapper to run Steam games on Linux with better compatibility (e.g., using Proton for Windows games)
    tailscale # Node agent for Tailscale, a mesh VPN built on WireGuard
    tailspin # Log file highlighter
    tail-tray # Tray icon to manage Tailscale
    teams-for-linux
    tesseract # Terminal OCR (Optical Character Recognition) tool to extract text from images, supporting multiple languages and output formats
    testdisk # Data recovery utilities
    thunderbird # Full-featured e-mail client
    tldr
    tmux
    tor-browser # Privacy-focused browser routing traffic through the Tor network
    tree
    tshark # Powerful network protocol analyzer
    udiskie
    udisks
    unblob # Extract files from any kind of container formats
    unrar
    unstable.cadcraft # 2D drafting app for DXF and DWG drawings
    unstable.deckcraft # Presentation app with PPTX support
    unstable.gridcraft # Spreadsheet app with XLSX, CSV and TSV support
    unstable.mitmproxy # Man-in-the-middle proxy
    unstable.officecli # Command-line tool for creating, reading and editing Office documents
    unstable.opencode-desktop # AI coding agent desktop client
    unstable.opencode # Terminal code editor with a focus on simplicity and performance, written in Rust
    unstable.pdfcraft # Open-source PDF workbench for reading, organizing, and securing documents
    unstable.photocraft # Open-source, native image editor with layered PSD/PSB support
    unstable.pi-coding-agent # Coding agent CLI with read, bash, edit, write tools and session management
    unstable.vscode-fhs # Wrapped variant of vscode which launches in an FHS compatible environment, should allow for easy usage of extensions without nix-specific modifications
    unstable.wordcraft # Word processor with DOCX, ODT and RTF support
    unzip
    usbmuxd # Daemon to multiplex connections to iOS devices (for tools like `ideviceinfo` and `idevicesyslog`)
    usbutils # `lsusb` — list USB devices
    util-linux
    v4l-utils # V4L utils and libv4l, provide common image formats regardless of the v4l device (for webcams)
    vde2 # Virtual Distributed Ethernet, an Ethernet compliant virtual network
    vim-full
    virt-manager
    vkbasalt # Vulkan post-processing (e.g., contrast, sharpening)
    vkd3d # Direct3D 12 to Vulkan translation (Wine/Proton)
    vlc
    wabt # WebAssembly Binary Toolkit
    watch
    webcamoid # Webcam Capture Software
    webex # All-in-one app to call, meet, message, and get work done
    wget # Download files from the web (handy for scripts or terminal use)
    wg-netmanager
    which
    wireguard-tools
    wireshark # Powerful network protocol analyzer
    wormhole-william # Terminal file transfer
    wxhexeditor # Hex Editor / Disk Editor for Huge Files or Devices
    x264 # H.264/MPEG-4 AVC video encoder
    x265 # H.265/HEVC video encoder
    xclip
    xcolor # Lightweight color picker for X11
    xdg-desktop-portal-gtk # Desktop integration portals for sandboxed apps
    xdg-launch # Command line XDG compliant launcher and tools
    xdg-user-dirs # Tool to help manage well known user directories like the desktop folder and the music folder
    xdg-utils # Desktop environment integration (e.g., `xdg-open`)
    xdotool # Command-line X11 automation tool (simulate keyboard input, mouse activity, window management, etc.)
    xdpyinfo
    xf86inputsynaptics # Synaptics touchpad driver for Xorg
    xrandr
    xsel
    xss-lock
    yazi # Blazing fast terminal file manager written in Rust, based on async I/O
    yaziPlugins.chmod # Add a chmod plugin to yazi to change file permissions from the file manager
    yaziPlugins.full-border # Add a full border to yazi for better visibility and aesthetics
    yaziPlugins.git # Show the status of Git file changes as linemode in the file list
    yaziPlugins.gitui # Integrate gitui into yazi to show git status and perform git operations from the file manager
    yaziPlugins.nord # Nord theme for yazi
    yaziPlugins.rich-preview # Add a rich preview plugin to yazi to show file previews (e.g., images, PDFs, markdown) in a side panel
    yaziPlugins.sudo # Allow yazi to ask for sudo password to perform privileged operations (e.g., delete files owned by root)
    yt-dlp # Command-line tool to download videos from YouTube.com and other sites (youtube-dl fork)
    zbar # Terminal barcode reader (supports various 1D and 2D barcode formats, e.g., QR codes)
    zellij # Terminal workspace with batteries included, written in Rust, with support for tabs, splits, plugins, and more
    zenmap # Offical nmap Security Scanner GUI
    (texlive.combine {
      inherit (texlive)
        scheme-medium
        xifthen
        ifmtarg
        framed
        paralist
        titlesec
        dvisvgm
        dvipng
        wrapfig
        amsmath
        ulem
        hyperref
        capt-of
        ;
    })
  ];

  fonts.enableDefaultPackages = true;
}
