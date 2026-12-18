{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    # Database Tools
    sqlite
    postgresql
    pgsql-tools
    
    # Disk & Storage
    baobab
    gnome-disk-utility
    gparted
    parted
    ntfs3g
    exfatprogs
    smartmontools
    rclone
    ncdu
    file
    ventoy-full-qt

    # System Monitoring & Hardware
    htop
    sysstat
    powertop
    lm_sensors
    fastfetch
    pciutils
    usbutils
    stress
    stress-ng

    # Networking
    gnome-network-displays
    ethtool
    dig
    dnslookup
    nmap
    netcat
    traceroute
    wakeonlan
    cloudflared
    cloud-utils

    # Archives & Compression
    file-roller
    zip
    unzip
    p7zip

    # GUI Utilities
    pavucontrol
    gucharmap
    lxappearance
    blueman
    shared-mime-info

    # Virtualization & Containers
    virt-viewer
    distrobox

    # Android
    android-tools
    scrcpy

    # Remote Access
    freerdp

    # Media
    ffmpeg

    # CLI Essentials
    vim
    wget
    curl
    coreutils-full
    jq
    lsof
    openssl

    # Nix & Development
    multipath-tools
    rcon-cli
    dconf2nix
    home-manager
    nix-index
    nixd
    nil
    nh
    nvd
    git
    lazygit
  ];
}
