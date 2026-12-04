{
    flake.modules.nixos.tablet = {
        lib,
        modulesPath,
        ...
    }: {
        # disable tpm
        systemd.tpm2.enable = false;
        boot.initrd.systemd.tpm2.enable = false;
        # include int3406_thermal so thermald/DPTF cannot override display brightness
        boot.blacklistedKernelModules = ["tpm" "tpm_tis" "tpm_crb" "tpm_tis_spi" "tpm_tis_i2c" "int3406_thermal"];

        # udev rules to stop side buttons from waking laptop and configure runtime PM
        services.udev.extraRules = ''
            ACTION=="add", SUBSYSTEM=="serio", DRIVERS=="atkbd", ATTR{firmware_id}=="PNP: PNP0303", ATTR{id/extra}=="00", ATTR{id/id}=="00", ATTR{id/proto}=="00", ATTR{id/type}=="06", ATTR{power/wakeup}="disabled"
            ACTION=="add", SUBSYSTEM=="usb", ATTR{idVendor}=="044e", ATTR{idProduct}=="1218", TEST=="power/control", ATTR{power/control}="on"
            ACTION=="add", SUBSYSTEM=="pci", TEST=="power/control", ATTR{power/control}="auto"
        '';

        environment.sessionVariables = {
            LIBVA_DRIVER_NAME = "iHD";
        };

        services.xserver.videoDrivers = [
            "i915"
            "intel"
        ];

        #undervolting
        services.undervolt = {
            enable = true;
            coreOffset = -80;
            gpuOffset = -70;
        };

        services.thermald.enable = true;

        imports = [
            (modulesPath + "/installer/scan/not-detected.nix")
        ];

        boot.initrd.availableKernelModules = ["xhci_pci" "nvme" "usb_storage" "sd_mod"];
        boot.initrd.kernelModules = ["i915"];
        boot.kernelModules = ["kvm-intel"];
        boot.kernelParams = [
            "usbcore.quirks=044e:1218:k"
            "pcie_aspm.policy=powersave"
            # tpm_tis and tpm_crb are built into the kernel (=y), so module blacklisting alone does not stop probing
            "initcall_blacklist=init_tis,crb_acpi_driver_init"
            "mitigations=off"
        ];
        boot.extraModulePackages = [];
        boot.extraModprobeConfig = ''
            options iwlwifi power_save=1
            options iwlmvm power_scheme=2
            options i915 enable_fbc=1
        '';

        fileSystems."/" = {
            device = "/dev/disk/by-uuid/11d6df86-a7c8-4ed7-b99e-39be2f289830";
            fsType = "ext4";
            options = ["noatime"];
        };

        fileSystems."/boot" = {
            device = "/dev/disk/by-uuid/F468-9288";
            fsType = "vfat";
            options = ["fmask=0077" "dmask=0077"];
        };

        swapDevices = [
            {device = "/dev/disk/by-uuid/0e7f40b8-fcd1-4012-8d82-9efb7471fe16";}
        ];

        zramSwap = {
            enable = true;
            memoryPercent = 50;
        };
        boot.kernel.sysctl = {
            "vm.swappiness" = 100;
            "kernel.nmi_watchdog" = 0;
            "vm.dirty_writeback_centisecs" = 1500;
        };

        # Enables DHCP on each ethernet and wireless interface. In case of scripted networking
        # (the default) this is the recommended approach. When using systemd-networkd it's
        # still possible to use this option, but it's recommended to use it in conjunction
        # with explicit per-interface declarations with `networking.interfaces.<interface>.useDHCP`.
        networking.useDHCP = lib.mkDefault true;
        networking.networkmanager.wifi.powersave = true;
        # networking.interfaces.wlp109s0.useDHCP = lib.mkDefault true;

        nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
        hardware.cpu.intel.updateMicrocode = true;
        hardware.enableAllHardware = true;
    };
}
