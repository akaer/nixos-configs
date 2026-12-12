{
  pkgs,
  lib,
  isLaptop,
  wifiDevice,
  config,
  ...
}:
{
  xresources.properties = {
    "xterm*backarrowKey" = false;
    "xterm*bellIsUrgent" = false;
    "xterm*bellSupressTime" = "100";
    "xterm*boldColors" = false;
    "xterm*cursorBlink" = "true";
    "xterm*cursorColor" = "reverse";
    "xterm*cursorOffTime" = "300";
    "xterm*cursorOnTime" = "800";
    "xterm*cursorUnderLine" = false;
    "xterm*dynamicColors" = true;
    "xterm*faceName" = "Iosevka Nerd Font Mono";
    "xterm*faceSize" = "10";
    "xterm*faceSize1" = "10";
    "xterm*faceSize2" = "12";
    "xterm*faceSize3" = "15";
    "xterm*faceSize4" = "18.25";
    "xterm*faceSize5" = "20.5";
    "xterm*faceSize6" = "25.5";
    "xterm*forceBoxChars" = false;
    "xterm*geometry" = "80x24";
    "xterm*highlightColor" = "XtDefaultForeground";
    "xterm*highlightReverse" = true;
    "xterm*highlightSelection" = true;
    "xterm*highlightTextColor" = "XtDefaultBackground";
    "xterm*internalBorder" = "0";
    "xterm*jumpScroll" = true;
    "xterm*limitFontsets" = "5";
    "xterm*locale" = true;
    "xterm*marginBell" = false;
    "xterm*metaSendsEscape" = true;
    "xterm*multiScroll" = true;
    "xterm*pointerShape" = "XTerm";
    "xterm*renderFont" = true;
    "xterm*saveLines" = "9999";
    "xterm*scaleHeight" = "1.0";
    "xterm*scrollBar" = false;
    "xterm*scrollKey" = true;
    "xterm*scrollTtyKeypress" = true;
    "xterm*scrollTtyOutput" = false;
    "xterm*selectToClipboard" = true;
    "xterm*termName" = "xterm-256color";
    "xterm*toolBar" = false;
    "xterm*ttyModes" = "erase ^?";
    "xterm*utf8" = "1";
    "xterm*utf8Fonts" = "always";
    "xterm*visualBell" = true;
  };

  xresources.extraConfig = builtins.readFile (
    pkgs.fetchFromGitHub {
      owner = "nordtheme";
      repo = "xresources";
      rev = "ba3b1b61bf6314abad4055eacef2f7cbea1924fb";
      sha256 = "sha256-vw0lD2XLKhPS1zElNkVOb3zP/Kb4m0VVgOakwoJxj74=";
    }
    + "/src/nord"
  );

  programs.rofi = {
    enable = true;
    settings.font = "Iosevka Nerd Font 10";
    settings.location = 0; # 0 = center (rofi >= 2 expects a number here)
    plugins = [
      pkgs.rofi-calc
      pkgs.rofi-emoji
      pkgs.rofi-bluetooth
      pkgs.rofi-power-menu
    ];
  };

  programs.i3status-rust = {
    enable = true;
    bars = {
      top = {
        icons = "awesome6";
        theme = "nord-dark";
        blocks = [
          {
            block = "net";
            device = wifiDevice;
            interval = 5;
          }
          {
            block = "cpu";
            format = " $icon $utilization ";
            format_alt = " $icon $frequency{ $boost|} ";
            interval = 3;
          }
          {
            block = "load";
            format = " $icon $1m ";
            interval = 1;
          }
          {
            block = "memory";
            format = " $icon $mem_total_used_percents.eng(w:2)";
            format_alt = " $icon_swap $swap_used_percents.eng(w:2) ";
          }
          {
            block = "disk_space";
            path = "/";
            alert = 10.0;
            warning = 20.0;
            info_type = "available";
            alert_unit = "GB";
            interval = 60;
            format = " $icon  /: $available.eng(w:2)";
          }
          {
            block = "sound";
            click = [
              {
                button = "left";
                cmd = "pavucontrol";
              }
            ];
          }
        ]
        ++ lib.optional isLaptop {
          block = "battery";
          format = " $icon  $percentage ";
        }
        ++ [
          {
            block = "time";
            interval = 60;
            format = "$icon  $timestamp.datetime(f:'%a %d.%m.%Y (CW: %U) %H:%M') ";
          }
        ];
      };
    };
  };

  programs.autorandr = lib.mkIf isLaptop {
    enable = true;
    profiles = {
      "notebook" = {
        fingerprint = {
          eDP-1 = "00ffffffffffff0006af3d2400000000001a0104951f117802a2b591575894281c505400000001010101010101010101010101010101843a8034713828403064310035ad10000018d02e8034713828403064310035ad10000018000000fe0041554f0a202020202020202020000000fe004231343048414e30322e34200a00e4";
        };
        config = {
          eDP-1 = {
            enable = true;
            primary = true;
            mode = "1920x1080";
            rate = "60.03";
            position = "0x0";
            filter = "nearest";
          };
        };
      };
      "arbeitszimmer" = {
        fingerprint = {
          eDP-1 = "00ffffffffffff0006af3d2400000000001a0104951f117802a2b591575894281c505400000001010101010101010101010101010101843a8034713828403064310035ad10000018d02e8034713828403064310035ad10000018000000fe0041554f0a202020202020202020000000fe004231343048414e30322e34200a00e4";
          DP-1 = "00ffffffffffff0004720705c1280000101d0103804627782aa0b59d5952a0260d5054bfef808180e1c0d1c0a940b300d100a9c081c0565e00a0a0a0295030203500bb892100001a000000ff005447434545303031335030300a000000fd00174c0f5a1e000a202020202020000000fc0045423332314851550a202020200116020327f052100504030207061f14131211161520212201230907078301000067030c0010001042023a801871382d40582c4500bb892100001e011d8018711c1620582c2500bb892100009e011d007251d01e206e285500bb892100001e8c0ad08a20e02d10103e9600bb89210000180000000000000000000000000000000093";
        };
        config = {
          eDP-1 = {
            enable = true;
            primary = false;
            mode = "1920x1080";
            rate = "60.03";
            position = "2560x0";
          };
          DP-1 = {
            enable = true;
            primary = true;
            mode = "2560x1440";
            rate = "59.95";
            position = "0x0";
          };
        };
      };
    };
  };

  services.autorandr = lib.mkIf isLaptop {
    enable = true;
    ignoreLid = true;
  };

  # https://nix-community.github.io/home-manager/options.xhtml#opt-xsession.windowManager.i3.enable
  xsession.windowManager.i3 = {
    enable = true;
    extraConfig = ''
      set $mode_system System (l) lock, (e) logout, (s) suspend, (r) reboot, (Shift+s) shutdown
      mode "$mode_system" {
        bindsym l exec --no-startup-id loginctl lock-session, mode "default"
        bindsym e exec --no-startup-id i3-msg exit, mode "default"
        bindsym s exec --no-startup-id loginctl lock-session && systemctl suspend, mode "default"
        bindsym r exec --no-startup-id systemctl reboot, mode "default"
        bindsym Shift+s exec --no-startup-id clipcatctl clear && systemctl poweroff -i, mode "default"

        # back to normal: Enter or Escape
        bindsym Return mode "default"
        bindsym Escape mode "default"
      }

      # Clipboard manager clipcat
      set $launcher-clipboard-insert clipcat-menu insert
      bindsym Mod4+p exec $launcher-clipboard-insert

      # Screenshot with flameshot
      bindsym Print exec flameshot gui -d 2000

      # Read bar or qr codes
      bindsym Mod4+q exec maim -qs | zbarimg -q --raw - | xclip -selection clipboard -f

      # OCR
      bindsym Mod4+o exec flameshot gui -s -r | tesseract - - | gxmessage -title "Decoded Data" -fn "Consolas 12" -wrap -geometry 640x480 -file -
    '';
    config = {
      modifier = "Mod4";
      terminal = "ghostty";
      fonts = {
        names = [ "Iosevka Nerd Font" ];
        style = "Regular";
        size = 8.0;
      };
      startup = [
        {
          # Home-manager generates the number-row workspace bindings in
          # alphabetical key order ("Mod4+0" before "Mod4+1"), so i3 parses
          # "workspace number 10" before "workspace number 1" and treats it
          # as the initial workspace on the first output. Force workspace 1
          # right after parsing to work around this.
          command = "i3-msg 'workspace number 1'";
          notification = false;
        }
        {
          command = "flameshot";
          notification = false;
        }
        {
          command = "xss-lock --transfer-sleep-lock -- i3lock --nofork -e -f -c 03062C";
          notification = false;
        }
        {
          command = "nm-applet";
          notification = false;
        }
        {
          command = "blueman-applet";
          notification = false;
        }
        {
          command = "solaar --window hide";
          notification = false;
        }
        {
          command = "handy --start-hidden";
          notification = false;
        }
        {
          command = "tail-tray";
          notification = false;
        }
      ];
      menu = "\"rofi -modi window,drun,run,ssh,calc -icon-theme 'Papirus-Nord' -show-icons -show drun -sidebar-mode -terminal ghostty -theme 'Arc-Dark'\"";
      keybindings = lib.mkOptionDefault {
        "Mod4+Shift+e" = "mode \"$mode_system\"";
      };
      bars = [
        {
          position = "top";
          fonts = {
            names = [
              "Iosevka Nerd Font"
              "Font Awesome 5 Free"
            ];
            style = "Regular";
            size = 10.0;
          };
          trayOutput = "primary";
          statusCommand = "${pkgs.i3status-rust}/bin/i3status-rs ~/.config/i3status-rust/config-top.toml";
        }
      ];
    };
  };

  services.dunst = {
    enable = true;
    iconTheme = {
      name = "papirus-nord";
      package = pkgs.papirus-nord;
    };
    settings = {
      global = {
        width = 300;
        height = 300;
        offset = "30x50";
        origin = "top-right";
        transparency = 10;
        frame_color = "#eceff1";
        font = "Iosevka Nerd Font 9";
      };

      urgency_low = {
        background = "#2E3440";
        foreground = "#D8DEE9";
        timeout = 10;
      };

      urgency_normal = {
        background = "#2E3440";
        foreground = "#D8DEE9";
        timeout = 10;
      };

      urgency_critical = {
        background = "#2E3440";
        foreground = "#D8DEE9";
        frame_color = "#BF616A";
        timeout = 20;
      };

    };
  };

  services.udiskie = {
    enable = true;
    automount = true;
    notify = true;
    tray = "always";
    settings = {
      program_options = {
        file_manager = "${pkgs.nemo-with-extensions}/bin/nemo";
      };
    };
  };

  services.clipcat = {
    enable = true;
    daemonSettings = {
      daemonize = true;
      max_history = 150;
    };
    ctlSettings = {
      server_endpoint = "/run/user/${toString config.home.uid}/clipcat/grpc.sock";
      log = {
        file_path = "/tmp/clipcatctl.log";
        emit_journald = true;
        emit_stdout = false;
        emit_stderr = false;
        level = "INFO";
      };
    };
    menuSettings = {
      server_endpoint = "/run/user/${toString config.home.uid}/clipcat/grpc.sock";
      finder = "rofi";
      rofi = {
        line_length = 100;
        menu_length = 30;
        menu_prompt = "Clipcat";
        extra_arguments = [
          "-mesg"
          "Please select a clip"
          "-theme"
          "Arc-Dark"
        ];
      };
    };
  };

  services.flameshot.enable = true;
  services.remmina.enable = true;
  services.remmina.addRdpMimeTypeAssoc = true;
  services.remmina.systemdService.enable = true;
}
