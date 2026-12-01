{
  hardware.graphics = {
    enable = true; 
  };

  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.finegrained = true;
    open = false;

    # PRIME configuration
    prime = {
      offload = {
        enable = true;
        enableOffloadCmd = true;
      };
      
      # GPU Bus IDs
      amdgpuBusId = "PCI:5@0:0:0";
      nvidiaBusId = "PCI:1@0:0:0";
    };

  };

  services.xserver.videoDrivers = [ 
    "amdgpu"
    "nvidia"
  ];
}
