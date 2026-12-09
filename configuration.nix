{
  inputs,
  pkgs,
  ...
}:
{
  imports = [
    ./hardware-configuration.nix
    inputs.home-manager.nixosModules.default
  ];

  boot = {
    loader = {
      systemd-boot = {
        enable = true;
        configurationLimit = 5;
      };
      efi.canTouchEfiVariables = true;
    };
    kernelPackages = pkgs.linuxPackages_latest;
  };

  networking = {
    networkmanager.enable = true;
    hostName = "katiapc";
    firewall.enable = true;
    nftables.enable = true;
    # networking.firewall.allowedTCPPorts = [ ... ];
    # networking.firewall.allowedUDPPorts = [ ... ];
  };

  hardware = {
    graphics = {
      enable = true;
    };
    nvidia = {
      open = true;
      modesetting.enable = true;
      nvidiaSettings = true;
    };
    keyboard.qmk.enable = true;
    i2c.enable = true;
  };

  services = {
    xserver.videoDrivers = [ "nvidia" ];
    power-profiles-daemon.enable = true;
    displayManager.ly = {
      enable = true;
      settings = {
        animation = "matrix";
        hide_version_string = true;
        session_log = "null";
      };
    };
    printing.enable = true;
    usbmuxd.enable = true;
    pulseaudio.enable = false;
    lact.enable = true;
    espanso.enable = true;
    pipewire = {
      enable = true;
      alsa = {
        enable = true;
        support32Bit = true;
      };
      pulse.enable = true;
    };
    udisks2.enable = true;
    # 2972 - JA11
    udev.extraRules = ''
      ATTRS{idVendor}=="2972", ATTRS{idProduct}=="0102", MODE="0660", GROUP="users"
    '';
  };

  swapDevices = [
    {
      device = "/var/lib/swapfile";
      size = 16 * 1024;
    }
  ];

  time.timeZone = "Europe/Kyiv";

  i18n = {
    defaultLocale = "en_US.UTF-8";
    extraLocaleSettings = {
      LC_ADDRESS = "uk_UA.UTF-8";
      LC_IDENTIFICATION = "uk_UA.UTF-8";
      LC_MEASUREMENT = "uk_UA.UTF-8";
      LC_MONETARY = "uk_UA.UTF-8";
      LC_NAME = "uk_UA.UTF-8";
      LC_NUMERIC = "uk_UA.UTF-8";
      LC_PAPER = "uk_UA.UTF-8";
      LC_TELEPHONE = "uk_UA.UTF-8";
      LC_TIME = "en_GB.UTF-8";
    };
  };

  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];
    max-jobs = 8;
    auto-optimise-store = true;
    extra-substituters = [ "https://noctalia.cachix.org" ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
  };

  security.rtkit.enable = true;

  users.users."dima" = {
    isNormalUser = true;
    description = "dima";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    shell = pkgs.zsh;
    packages = with pkgs; [
    ];
  };

  fonts = {
    packages = with pkgs; [
      corefonts
      commit-mono
    ];

    fontconfig.defaultFonts = {
      monospace = [ "CommitMono" ];
      sansSerif = [ "Noto Sans" ];
      serif = [ "Noto Serif" ];
    };
  };

  qt.platformTheme = "qt5ct";

  programs = {
    bat.enable = true;
    ente-auth.enable = true;
    firefox.enable = true;
    fzf = {
      keybindings = true;
      fuzzyCompletion = true;
    };
    gamescope.enable = true;
    gamemode.enable = true;
    google-chrome.enable = true;
    hyprland = {
      enable = true;
      withUWSM = true;
      xwayland.enable = true;
    };
    localsend.enable = true;
    neovim = {
      enable = true;
      defaultEditor = true;
      vimAlias = true;
    };
    nh = {
      enable = true;
      flake = "/home/dima/nix";
      clean.enable = true;
      clean.extraArgs = "--keep 5 --keep-since 6d";
    };
    obs-studio.enable = true;
    starship = {
      enable = true;
      enableZshIntegration = true;
    };
    steam = {
      enable = true;
      extraCompatPackages = [ pkgs.proton-ge-bin ];
    };
    tmux = {
      enable = true;
    };
    vscode.enable = true;
    yazi.enable = true;
    zoom-us.enable = true;
    zoxide = {
      enable = true;
      flags = [ "--cmd cd" ];
    };
    zsh = {
      enable = true;
    };
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  environment = {
    sessionVariables = {
      NIXOS_OZONE_WL = "1";
    };
    systemPackages = with pkgs; [
      age
      alacritty
      bitwarden-desktop
      bluetui
      bottom
      brave-origin
      bruno
      calc
      ddcutil
      discord
      dos2unix # qmk dependency
      duf
      eza
      fastfetch
      fd
      firefox-devedition
      fzf
      fzf-zsh-plugin
      gcc
      ghostty
      gimp
      gitleaks
      gnome-epub-thumbnailer
      gnumake
      (heroic.override {
        extraPkgs =
          pkgs': with pkgs'; [
            gamescope
            gamemode
          ];
      })
      imv
      kdePackages.dolphin
      libreoffice
      lutris
      mailspring
      ncdu
      nemo
      newsraft
      nodejs
      obsidian
      playerctl
      ppsspp
      protonplus
      qbittorrent
      qmk
      ripgrep-all
      telegram-desktop
      tlrc
      tree-sitter
      unzip
      vivaldi
      vivaldi-ffmpeg-codecs
      vlc
      yt-dlp
      zed-editor
      zsh-fzf-tab
      zsh-syntax-highlighting

      # nvim lsp
      bash-language-server
      emmet-language-server
      gopls
      lua-language-server
      nil
      stylua
      tailwindcss-language-server
      typescript-language-server
      vscode-langservers-extracted # css, html, json, eslint

      # nvim tools
      black
      isort
      prettier
      prettierd
      shellcheck
      shfmt
    ];
  };

  system.stateVersion = "26.05";
}
