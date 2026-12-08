{
    self,
    inputs,
    ...
}: {
    flake.modules.nixos.tablet = {lib, ...}: {
        imports = [
            self.modules.nixos.base
            self.modules.nixos.desktopBase
            self.modules.nixos.intelGraphics
            self.modules.nixos.wacom
            self.modules.nixos.auto-cpufreq
            self.modules.nixos.bluetooth
            self.modules.nixos.gui
            self.modules.nixos.gaming

            self.modules.nixos.sway
            self.modules.nixos.robert
        ];

        config = {
            host = "tablet";
            mainUser = "robert";

            # Keep hardware.sane and avahi enabled for the Brother ADS-2700W scanner without CUPS
            services.printing.enable = lib.mkForce false;

            # Cap battery boost at 2.2 GHz to avoid high-voltage turbo power spikes
            services.auto-cpufreq.settings.battery.scaling_max_freq = 2200000;
        };
    };

    flake.nixosConfigurations.tablet = inputs.nixpkgs.lib.nixosSystem {
        modules = [
            self.modules.nixos.tablet
        ];
    };

    flake.modules.homeManager.tablet = {
        imports = [
            self.modules.homeManager.base
            self.modules.homeManager.desktopBase
            self.modules.homeManager.sway
        ];

        config.host = "tablet";
        config.mainUser = "robert";
    };

    flake.homeConfigurations.tablet = inputs.home-manager.lib.homeManagerConfiguration {
        pkgs = inputs.nixpkgs.legacyPackages.x86_64-linux;
        extraSpecialArgs = {inherit inputs;};

        modules = [
            self.modules.homeManager.tablet
        ];
    };
}
