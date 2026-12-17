{ ... }: {
  virtualisation = {
    # waydroid.enable = true;
    docker = {
      enable = true;
      listenOptions = [
        "/run/docker.sock"
        "127.0.0.1:2375"
      ];
    };
    # libvirtd = {
    #   enable = true;
    #   qemu = {
    #     package = pkgs.qemu_kvm;
    #     swtpm.enable = true;
    #     runAsRoot = false;
    #     ovmf = {
    #       enable = false;
    #       packages = [(pkgs.OVMF.override {
    #         secureBoot = true;
    #         tpmSupport = true;
    #       }).fd];
    #     };
    #   };
    # };
  };
}