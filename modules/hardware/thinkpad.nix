{ pkgs, ... }: {
  imports = [
    ./misc/battery-power.nix
    ./misc/power-button.nix
    ./misc/cpu-freq.nix
    ./misc/tzupdate.nix
    ./misc/fakecam.nix
    ./core/hibernation.nix
    ./core/firmware.nix
    ./core/kernel.nix
    ./core/igpu.nix
    ./core/tpm.nix
  ];

  systemd.coredump.settings.Coredump = { Storage = "none"; ProcessSizeMax = 0; };
  # ^^^ coredumps consume every single bit of disk space on every resume from suspend
  
  boot = {
    # kernelPackages = pkgs.linuxPackages_zen;
    kernel.sysctl."vm.laptop_mode" = 5;
    initrd.availableKernelModules = [ "thinkpad_acpi" ];
    kernelParams = [
      "i915.enable_psr=1"
      "pcie_aspm=force"
      "nmi_watchdog=0"
      # ^^ potential instability, but improves battery life
      
      "loglevel=3"
      "i915.enable_guc=3"
      "i915.enable_fbc=1"
      "msr.allow-writes=on"
      "nvme_core.default_ps_max_latency_us=0"
    ];
  };
  nixpkgs.overlays = [
    (final: prev: {
      throttled = prev.throttled.overrideAttrs (old: {
        pythonPath = (old.pythonPath or []) ++ [ final.python3Packages.dbus-next ];
      });
    })
  ];
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = false;
  };
  services = {
    throttled = {
      enable = true;
      extraConfig = ''
        [GENERAL]
        Enabled: True
        Update_Rate_s: 30
    
        [BATTERY]
        Update_Rate_s: 30
        PL1_Tdp_W: 10
        PL1_Duration_s: 28
        PL2_Tdp_W: 15
        PL2_Duration_s: 0.002
        Trip_Temp_C: 75
    
        [AC]
        Update_Rate_s: 5
        PL1_Tdp_W: 18
        PL1_Duration_s: 28
        PL2_Tdp_W: 25
        PL2_Duration_s: 0.002
        Trip_Temp_C: 80
    
        [UNDERVOLT]
        CORE: -40
        CACHE: -40
        GPU: -30
        UNCORE: -30
        ANALOGIO: 0
      '';
    };
    thinkfan = {
      enable = true;
      levels = [
        [ "level auto"       0  55  ]
        [ 3                  55 65  ]
        [ 7                  65 75  ]
        [ "level full-speed" 75 100 ]
      ];
    };
    hardware.bolt.enable = true;
  };
  environment.systemPackages = with pkgs; [
    intel-gpu-tools
    throttled
    tlp
  ];
}
