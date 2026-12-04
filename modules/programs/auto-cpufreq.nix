{
    flake.modules.nixos.auto-cpufreq = {
        services.auto-cpufreq.enable = true;
        services.auto-cpufreq.settings = {
            battery = {
                governor = "powersave";
                energy_performance_preference = "balance_power";
                turbo = "always";
            };

            charger = {
                governor = "powersave";
                energy_performance_preference = "balance_performance";
                turbo = "always";
            };
        };
    };
}
