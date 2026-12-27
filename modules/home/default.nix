{
  config,
  pkgs,
  ...
}:
let
  silverbullet = pkgs.writeShellApplication {
    name = "silverbullet";
    runtimeInputs = with pkgs; [
      coreutils
      curl
    ];
    text = ''
      app="${config.home.homeDirectory}/Applications/SilverBullet.AppImage"
      url="https://release.silverbullet.md/electron/artifacts/3.0.2/linux/x64/SilverBullet-3.0.2-linux-x86_64.AppImage"

      if [ ! -x "$app" ]; then
        mkdir -p "$(dirname "$app")"
        tmp="$app.part.$$"
        curl -fL --retry 3 -o "$tmp" "$url"
        chmod +x "$tmp"
        mv "$tmp" "$app"
      fi

      exec "$app" "$@"
    '';
  };
in
{
  imports = [
    ./shell.nix
    ./apps.nix
    ./desktop.nix
    ./packages.nix
    ./opencode.nix
  ];

  xdg.desktopEntries.nemo = {
    name = "Nemo";
    exec = "${pkgs.nemo-with-extensions}/bin/nemo";
  };

  xdg.desktopEntries.silverbullet = {
    name = "SilverBullet";
    exec = "${silverbullet}/bin/silverbullet";
    categories = [ "Office" ];
    terminal = false;
  };

  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "inode/directory" = [ "nemo.desktop" ];
      "application/x-gnome-saved-search" = [ "nemo.desktop" ];
      "text/html" = "firefox.desktop";
      "x-scheme-handler/http" = "firefox.desktop";
      "x-scheme-handler/https" = "firefox.desktop";
      "x-scheme-handler/about" = "firefox.desktop";
      "x-scheme-handler/unknown" = "firefox.desktop";
      "application/epub+zip" = "mupdf.desktop";
      "application/oxps" = "mupdf.desktop";
      "application/pdf" = "mupdf.desktop";
      "application/vnd.ms-xpsdocument" = "mupdf.desktop";
      "application/x-cbz" = "mupdf.desktop";
      "application/x-pdf" = "mupdf.desktop";
    };
  };

  fonts.fontconfig = {
    enable = true;
    defaultFonts.monospace = [
      "Iosevka Nerd Font"
    ];
    hinting = "slight";
    antialiasing = true;
    subpixelRendering = "rgb";
  };

  home.packages = with pkgs; [
    silverbullet
    corefonts
    font-awesome_6
    noto-fonts
    nerd-fonts.dejavu-sans-mono
    nerd-fonts.fira-code
    nerd-fonts.iosevka
    nerd-fonts.sauce-code-pro
    nerd-fonts.symbols-only
    nerd-fonts.noto
    nerd-fonts.jetbrains-mono
  ];

  gtk = {
    enable = true;
    theme.name = "Nordic";
    gtk2 = {
      extraConfig = ''
        gtk-application-prefer-dark-theme=true
        gtk-font-name="FiraCode Nerd, 10"
      '';
    };
    gtk3 = {
      extraCss = ''
        VteTerminal, vte-terminal {
          padding: 30px;
        }
      '';
      extraConfig = {
        "gtk-application-prefer-dark-theme" = true;
        "gtk-font-name" = "FiraCode Nerd, 10";
      };
    };
    gtk4.extraConfig = {
      "gtk-font-name" = "FiraCode Nerd,10";
    };
    gtk4.theme = null;
  };

  qt = {
    enable = true;
    platformTheme.name = "gtk3";
  };

  home.sessionVariables = {
    PROMPT_COMMAND = "history -a";
    MANPAGEA = "sh -c 'col --no-backspaces --spaces | bat --language man --theme Nord'";
    MANROFFOPT = "-c";
    PAGER = "bat --theme Nord";
  };

  home.stateVersion = "26.05";
}
