{inputs, ...}: {
    flake.modules.nixos.base = {pkgs, ...}: {
        nixpkgs.config.allowUnfree = true;
        nixpkgs.config.permittedInsecurePackages = [];
        nix.settings.experimental-features = ["nix-command" "flakes"];
        nix.settings.trusted-users = ["root" "robert"];
        nix.settings.auto-optimise-store = true;
        nix.nixPath = ["nixpkgs=${inputs.nixpkgs}"];

        environment.systemPackages = with pkgs; [
            home-manager
        ];

        nix.gc.automatic = true;
        nix.gc.options = "--delete-older-than 14d";

        # links /libexec from derivations to /run/current-system/sw
        environment.pathsToLink = ["/libexec"];

        system.stateVersion = "23.05";
    };

    flake.modules.homeManager.base = {config, ...}: {
        nixpkgs.config = {
            allowUnfree = true;
        };

        home = {
            username = config.mainUser;
            homeDirectory = "/home/${config.mainUser}";

            stateVersion = "23.11";
        };
    };
}
