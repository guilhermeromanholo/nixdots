{
  flake.modules.nixos.tesla = {
    fileSystems."/".fsType = "tmpfs";
    fileSystems."/".device = "/dev/null";

    boot.initrd.availableKernelModules = [
      "nvme"
      "sd_mod"
      "xhci_pci"
      "usb_storage"
    ];

    boot.kernelModules = [
      "kvm-intel"
    ];

    hardware.cpu.intel.updateMicrocode = true;
  };
}
