{
  config,
  pkgs,
  isLaptop,
  ...
}:
{
  programs.chromium = {
    enable = true;
    package = pkgs.ungoogled-chromium;
  };

  programs.firefox = {
    enable = true;
    configPath = "${config.xdg.configHome}/mozilla/firefox";
    languagePacks = [
      "en-US"
      "de"
    ];
    # https://mozilla.github.io/policy-templates/
    policies = {
      AutofillAddressEnabled = false;
      AutofillCreditCardEnabled = false;
      DisableAccounts = true;
      DisableAppUpdate = true;
      DisableFeedbackCommands = true;
      DisableFirefoxAccounts = true;
      DisableFirefoxScreenshots = true;
      DisableFirefoxStudies = true;
      DisableFormHistory = true;
      DisablePasswordReveal = true;
      DisablePocket = true;
      DisableSetDesktopBackground = true;
      DisableTelemetry = true;
      DisplayBookmarksToolbar = "always";
      DontCheckDefaultBrowser = true;
      OverrideFirstRunPage = "";
      OverridePostUpdatePage = "";
      SearchBar = "unified";
      EnableTrackingProtection = {
        Cryptomining = true;
        Fingerprinting = true;
        Locked = true;
        Value = true;
      };
    };
    profiles = {
      default = {
        id = 0;
        settings = {
          "accessibility.typeaheadfind.flashBar" = 0;
          "app.normandy.first_run" = false;
          "app.normandy.migrationsApplied" = 12;
          "app.shield.optoutstudies.enabled" = false;
          "browser.aboutConfig.showWarning" = false;
          "browser.contentblocking.category" = "standard";
          "browser.crashReporter.memtest" = false;
          "browser.download.animateNotifications" = false;
          "browser.download.useDownloadDir" = true;
          "browser.ml.chat.enabled" = false;
          "browser.ml.chat.sidebar" = false;
          "browser.ml.enable" = false;
          "browser.newtabpage.activity-stream.asrouter.userprefs.cfr.addons" = false;
          "browser.newtabpage.activity-stream.asrouter.userprefs.cfr.features" = false;
          "browser.newtabpage.activity-stream.feeds.smartshortcutsfeed" = false;
          "browser.newtabpage.activity-stream.feeds.telemetry" = false;
          "browser.newtabpage.activity-stream.images.smart" = false;
          "browser.newtabpage.activity-stream.section.highlights.includePocket" = false;
          "browser.newtabpage.activity-stream.showSponsored" = false;
          "browser.newtabpage.activity-stream.showSponsoredTopSites" = false;
          "browser.newtabpage.activity-stream.system.showSponsored" = false;
          "browser.newtabpage.activity-stream.telemetry" = false;
          "browser.newtabpage.pinned" = "";
          "browser.ping-centre.telemetry" = false;
          "browser.safebrowsing.downloads.enabled" = false;
          "browser.safebrowsing.enabled" = false;
          "browser.safebrowsing.malware.enabled" = false;
          "browser.safebrowsing.phishing.enabled" = false;
          "browser.search.defaultenginename" = "DuckDuckGo";
          "browser.search.geoip.url" = "blank";
          "browser.search.isUS" = false;
          "browser.search.order.1" = "DuckDuckGo";
          "browser.search.region" = "US";
          "browser.shell.checkDefaultBrowser" = false;
          "browser.startup.homepage" = "about:profiles";
          "browser.tabs.animate" = false;
          "browser.tabs.crashReporting.sendReport" = false;
          "browser.tabs.groups.smart.enabled" = false;
          "browser.tabs.groups.smart.searchTopicEnabled" = false;
          "browser.tabs.groups.smart.userEnabled" = false;
          "browser.topsites.contile.enabled" = false;
          "browser.translations.automaticallyPopup" = false;
          "browser.urlbar.autoFill" = false;
          "datareporting.healthreport.uploadEnabled" = false;
          "datareporting.policy.dataSubmissionPolicyAcceptedVersion" = 2;
          "distribution.searchplugins.defaultLocale" = "en-US";
          "doh-rollout.balrog-migration-done" = true;
          "doh-rollout.doneFirstRun" = true;
          "dom.battery.enabled" = false;
          "dom.forms.autocomplete.formautofill" = false;
          "extensions.autoDisableScopes" = 0;
          "extensions.formautofill.addresses.enabled" = false;
          "extensions.formautofill.creditCards.enabled" = false;
          "extensions.pocket.enabled" = false;
          "extensions.update.enabled" = false;
          "font.name.monospace.x-western" = "FiraCode Nerd Font";
          "general.useragent.locale" = "en-US";
          "geo.enabled" = false;
          "geo.wifi.uri" = "blank";
          "gfx.webrender.all" = true;
          "gfx.x11-egl.force-enabled" = true;
          "identity.fxaccounts.enabled" = false;
          "keyword.enabled" = true;
          "media.autoplay.default" = 2;
          "media.ffmpeg.vaapi.enabled" = true;
          "media.gmp-widevinecdm.enabled" = true;
          "media.hardware-video-decoding.force-enabled" = true;
          "media.peerconnection.ice.no_host" = false;
          "media.rdd-ffmpeg.enabled" = true;
          "media.videocontrols.picture-in-picture.video-toggle.has-used" = true;
          "network.dns.disablePrefetch" = true;
          "network.http.speculative-parallel-limit" = 0;
          "network.predictor.enabled" = false;
          "network.prefetch-next" = false;
          "network.trr.mode" = 5;
          "network.trr.uri" = "";
          "pdfjs.enableScripting" = false;
          "plugins.enumerable_names" = "blank";
          "privacy.donottrackheader.enabled" = true;
          "privacy.purge_trackers.date_in_cookie_database" = 0;
          "privacy.resistFingerprinting" = false;
          "privacy.resistFingerprinting.letterboxing" = false;
          "privacy.sanitize.pending" = "[{'id':'newtab-container','itemsToClear':[],'options':{}}]";
          "privacy.trackingprotection.enabled" = true;
          "privacy.trackingprotection.socialtracking.enabled" = true;
          "signon.rememberSignons" = false;
          "toolkit.telemetry.archive.enabled" = false;
          "toolkit.telemetry.bhrPing.enabled" = false;
          "toolkit.telemetry.enabled" = false;
          "toolkit.telemetry.firstShutdownPing.enabled" = false;
          "toolkit.telemetry.hybridContent.enabled" = false;
          "toolkit.telemetry.newProfilePing.enabled" = false;
          "toolkit.telemetry.reportingpolicy.firstRun" = false;
          "toolkit.telemetry.shutdownPingSender.enabled" = false;
          "toolkit.telemetry.unified" = false;
          "toolkit.telemetry.updatePing.enabled" = false;
          "widget.disable-workspace-management" = true;
          "widget.dmabuf.force-enabled" = true;
        };
        extensions.packages = with pkgs.nur.repos.rycee.firefox-addons; [
          bitwarden
          languagetool
          linkding-extension
          privacy-badger
          theme-nord-polar-night
          ublock-origin
        ];
      };
    };
  };

  programs.alacritty = {
    enable = true;
    theme = "nord";
    settings = {
      font = {
        size = if isLaptop then 7.0 else 11.0;
        normal = {
          family = "Iosevka Nerd Font";
          style = "Regular";
        };
        bold = {
          family = "Iosevka Nerd Font";
          style = "Bold";
        };
        italic = {
          family = "Iosevka Nerd Font";
          style = "Italic";
        };
        bold_italic = {
          family = "Iosevka Nerd Font";
          style = "Bold Italic";
        };
      };
    };
  };

  programs.ghostty = {
    enable = true;
    enableBashIntegration = true;
    enableFishIntegration = false;

    settings = {
      font-family = "Iosevka Nerd Font";
      font-size = if isLaptop then 7 else 11;
      theme = "Nord";
      window-padding-x = 10;
      window-padding-y = 10;
      window-decoration = "none";
      cursor-style = "block";
      cursor-style-blink = true;
      mouse-hide-while-typing = true;
      copy-on-select = "clipboard";
      window-inherit-working-directory = true;
      window-save-state = "always";
      notify-on-command-finish = "unfocused";
    };
  };

  programs.git = {
    enable = true;
    package = pkgs.gitFull;
    lfs.enable = true;
    settings = {
      alias = {
        lg = "log --color --graph --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset' --abbrev-commit --date=relative";
        graph = "log --decorate --oneline --graph";
      };
      branch.autosetuprebase = "always";
      color.ui = true;
      core.askPass = ""; # needs to be empty to use terminal for ask pass
      fetch.showForcedUpdates = true;
      github.user = "akaer";
      merge.tool = "meld";
      user.email = "andre.raabe@gmail.com";
      user.name = "André Raabe";
    };
  };

  programs.delta = {
    enable = true;
    enableGitIntegration = true;
    options = {
      syntax-theme = "Nord";
      minus-style = "#fdf6e3 #dc322f";
      plus-style = "#fdf6e3 #859900";
      side-by-side = false;
    };
  };

  programs.vim = {
    enable = true;
    settings = {
      number = true;
    };
    # Search plugins: nix-env -f '<nixpkgs>' -qaP -A vimPlugins
    plugins = with pkgs.vimPlugins; [
      command-t
      nerdtree
      nord-vim
      supertab
      syntastic
      vim-airline
      vim-airline-themes
      vim-fugitive
      vim-sensible
    ];
    extraConfig = ''
      set laststatus=2
      set pastetoggle=<f11>
      let mapleader=","
      set showmatch

      set hlsearch
      set smartcase
      set ignorecase
      set incsearch

      set autoindent
      set expandtab
      set shiftwidth=4
      set tabstop=4
      set softtabstop=4
      set smarttab
      set smartindent

      set cursorline

      " Set encoding
      set encoding=utf-8

      " Disable Backup and Swap files
      set noswapfile
      set nobackup
      set nowritebackup

      set list listchars=tab:»·,trail:·
      " Disable Mode Display because Status line is on
      set noshowmode

      " Strip trailing whitespaces on each save
      fun! <SID>StripTrailingWhitespaces()
        let l = line(".")
        let c = col(".")
        %s/\s\+$//e
        call cursor(l, c)
      endfun
      autocmd BufWritePre * :call <SID>StripTrailingWhitespaces()

      " Close window if last remaining window is NerdTree
      autocmd bufenter * if (winnr("$") == 1 && exists("b:NERDTree") && b:NERDTree.isTabTree()) | q | endif

      " Disable code folding
      set nofoldenable

      nnoremap <f2> :NERDTreeToggle<cr>

      " this is needed to let vim do the color stuff correctly within just alacritty
      if (has("termguicolors"))
        set termguicolors
      endif
      "set t_Co=256

      if has('gui_running')
        set guifont=Iosevka\ Nerd\ Font\ Medium\ 10
      end

      let g:airline_powerline_fonts=1
      let g:airline_theme='nord'
      let g:airline#extensions#tabline#enabled=1
      let g:airline#extensions#tabline#fnamemod=':t'
      let g:airline#extensions#tabline#formatter='unique_tail'

      colorscheme nord
      let g:nord_italic=1
      let g:nord_italic_comments=1
      let g:nord_underline=1
      let g:nord_cursor_line_number_background=1
    '';
  };

  programs.tmux = {
    enable = true;
    baseIndex = 1;
    clock24 = true;
    mouse = true;
    prefix = "C-a";
    terminal = "xterm-256color";
    aggressiveResize = true;
    historyLimit = 100000;
    resizeAmount = 5;
    escapeTime = 0;

    # Search plugins: nix-env -f '<nixpkgs>' -qaP -A tmuxPlugins
    plugins = with pkgs.tmuxPlugins; [
      battery
      cpu
      fzf-tmux-url
      nord
      prefix-highlight
      sensible
      yank
    ];
    extraConfig = ''
      set -g update-environment "SSH_ASKPASS SSH_AUTH_SOCK SSH_AGENT_PID SSH_CONNECTION DISPLAY"
      # split panes using | and -
      bind | split-window -h
      bind - split-window -v
      unbind '"'
      unbind %
      # don't rename windows automatically
      set-option -g allow-rename off

      # Fix issues with opencode and Shift+Return
      set -g extended-keys always
      set -as terminal-features 'xterm*:extkeys'
      set -s extended-keys-format csi-u
    '';
  };

  programs.yazi = {
    enable = true;
    plugins = {
      chmod = pkgs.yaziPlugins.chmod;
      full-border = pkgs.yaziPlugins.full-border;
      git = pkgs.yaziPlugins.git;
      gitui = pkgs.yaziPlugins.gitui;
      nord = pkgs.yaziPlugins.nord;
      rich-preview = pkgs.yaziPlugins.rich-preview;
      sudo = pkgs.yaziPlugins.sudo;
    };
  };
}
