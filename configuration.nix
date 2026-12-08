	# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  nix.settings.experimental-features = ["nix-command" "flakes"];
  networking.hostName = "askeladd"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  networking.extraHosts = ''
    127.0.0.1 m1 m2 m3
  '';
  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";
  
  # Bluetooth
  hardware.bluetooth.enable = true;
  services.blueman.enable = true;
 
  services.mysql = {
    enable = true;
    package = pkgs.mysql84;
  };
  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Asia/Kolkata";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_IN";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_IN";
    LC_IDENTIFICATION = "en_IN";
    LC_MEASUREMENT = "en_IN";
    LC_MONETARY = "en_IN";
    LC_NAME = "en_IN";
    LC_NUMERIC = "en_IN";
    LC_PAPER = "en_IN";
    LC_TELEPHONE = "en_IN";
    LC_TIME = "en_IN";
  };

  # Enable the X11 windowing system.
  # You can disable this if you're only using the Wayland session.
  services.xserver.enable = true;

  # Enable the KDE Plasma Desktop Environment.
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    # If you want to use JACK applications, uncomment this
    #jack.enable = true;

    # use the example session manager (no others are packaged yet so this is enabled by default,
    # no need to redefine it in your config for now)
    #media-session.enable = true;
  };

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.askeladd = {
    isNormalUser = true;
    description = "askeladd";
    extraGroups = [ "networkmanager" "wheel" "docker" ];
    packages = with pkgs; [
      kdePackages.kate
    #  thunderbird
    ];
  };

  # Install firefox.
  programs.firefox.enable = true;
  # Run AppImages directly
  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  virtualisation.docker = {
	enable = true;
	package = pkgs.docker_29;
  };
  virtualisation.podman.enable = true;
  services.prometheus.enable = true;

  # Make libstdc++ (and other common libs) visible to foreign binaries
  programs.nix-ld = {
    enable = true;
    libraries = with pkgs; [
      stdenv.cc.cc.lib zlib openssl glib nss nspr
      dbus atk at-spi2-atk cups libdrm expat libxkbcommon
      xorg.libX11 xorg.libXcomposite xorg.libXdamage
      xorg.libXext xorg.libXfixes xorg.libXrandr xorg.libxcb
      mesa libgbm pango cairo alsa-lib
    ];
  };
  
  environment.systemPackages = with pkgs; [
   # vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
   # Editors / basics
    vim
    wget
    git
    curl
    unzip
    jq
    ripgrep
    fd
    zed-editor
    gh
    zip

    # Core
    gcc
    gdb
    cmake
    meson
    ninja
    pkg-config
    conda
    # C / C++ libs
    glibc
    glibc.dev
    gcc
    libgcc
    gnumake
    extra-cmake-modules
    #libstdcxx5

   # Python
    python312
    (python312.withPackages (ps: with ps; [
        ipykernel
	notebook
    ]))
    python312Packages.pip
    python312Packages.virtualenv

   # Node / JS / TS
    nodejs_20
    nodePackages.npm
    nodePackages.yarn
    nodePackages.pnpm
    nodePackages.typescript

   # Go
    go
    google-chrome
   # IDE
    vscode
    code-cursor
    claude-code
   #other apps
    kdePackages.neochat
    brave
    kitty
    jq
    uv
    kubectl
   # Docker / containers
    docker-compose
    vlc   
    # Kubernetes
    kubectl
    kind
    minikube
    podman
    openssl
    helm
    mysql-workbench
    slack 
 ];
  # Allow Matrix E2EE dependency (required for NeoChat)
  nixpkgs.config.permittedInsecurePackages = [
    "olm-3.2.16"
  ];

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.11"; # Did you read the comment?

}

