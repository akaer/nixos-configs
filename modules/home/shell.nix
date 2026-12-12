{ pkgs, ... }:
{
  programs.direnv = {
    enable = true;
    enableBashIntegration = true;
    nix-direnv.enable = true;
  };

  programs.dircolors = {
    enable = true;
    enableBashIntegration = true;
  };

  programs.bat = {
    enable = true;
    extraPackages = with pkgs.bat-extras; [
      batgrep
      batwatch
      prettybat
    ];
    config = {
      theme = "Nord";
      pager = "less -FR";
    };
  };

  programs.btop = {
    enable = true;
    settings = {
      truecolor = true;
      color_theme = "nord";
      theme_background = true;
    };
  };

  programs.powerline-go = {
    enable = true;
    newline = true;
    settings = {
      hostname-only-if-ssh = true;
      numeric-exit-codes = true;
      theme = "gruvbox";
    };
    modules = [
      "time"
      "user"
      "host"
      "ssh"
      "cwd"
      "gitlite"
      "nix-shell"
    ];
  };

  programs.fzf = {
    enable = true;
    enableBashIntegration = true;
    tmux.enableShellIntegration = true;
    defaultOptions = [ "--color 16" ];
  };

  programs.bash = {
    enable = true;
    enableCompletion = true;
    historyControl = [
      "ignoreboth"
      "erasedups"
    ];
    historyFileSize = 90000;
    historySize = 10000;
    historyIgnore = [
      "?"
      "??"
      "???"
      "bash"
      "clear"
      "exit"
      "man*"
      "*--help"
    ];
    bashrcExtra = ''
      HISTTIMEFORMAT="(%d.%m.%y) "
      # Workaround for nix-shell --pure
      if [ "$IN_NIX_SHELL" == "pure" ]; then
          if [ -x "$HOME/.nix-profile/bin/powerline-go" ]; then
              alias powerline-go="$HOME/.nix-profile/bin/powerline-go"
          elif [ -x "/run/current-system/sw/bin/powerline-go" ]; then
              alias powerline-go="/run/current-system/sw/bin/powerline-go"
          fi
      fi

      # include .bashrc_local if it exists
      [[ -f ~/.bashrc_local ]] && . ~/.bashrc_local
    '';
    initExtra = ''
      if command -v keychain > /dev/null 2>&1; then eval $(keychain --eval --nogui id_ed25519 --quiet); fi
      if [[ "$TERM_PROGRAM" == "ghostty" ]]; then
        export TERM=xterm-256color
      fi
    '';
    shellAliases = {
      cp = "cp -iv";
      diff = "colordiff";
      grep = "grep --color=auto";
      dmesg = "sudo dmesg --human --color=always";
      ll = "ls --color=auto -lha";
      ln = "ln -iv";
      # Latest version can be build with: docker build -t lazyteam/lazydocker https://github.com/jesseduffield/lazydocker.git
      #lzd = "docker run --rm -it --name lazydocker -v /var/run/docker.sock:/var/run/docker.sock -v $HOME/.config/lazydocker:/.config/jesseduffield/lazydocker lazyteam/lazydocker";
      mv = "mv -iv";
      myextip = "curl ipinfo.io/ip";
      rm = "rm -iv";
      docker-ips = "docker inspect \$(docker ps -q) | jq -r '.[] | \"\(.Name | ltrimstr(\"/\")) - \(.NetworkSettings.Networks | to_entries[] | .value.IPAddress)\"'";
    };
    shellOptions = [
      "histappend"
      "extglob"
      "globstar"
      "checkjobs"
      "checkwinsize"
    ];
  };

  programs.readline = {
    enable = true;
    extraConfig = ''
      # Show tab-completion options on first <tab> instead of waiting
      # for multiple completions.
      set show-all-if-ambiguous on

      # Case insensitive tab-completion
      set completion-ignore-case on

      $if Bash
        # In bash only, enable "magic space" so that typing space
        # will show completions. i.e. !!_ (where _ is space)
        # will expand !! for you.
        Space: magic-space
      $endif
    '';
  };
}
