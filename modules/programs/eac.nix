{inputs, ...}: {
    flake.modules.nixos.eac = {
        config,
        lib,
        pkgs,
        ...
    }: let
        # Epic's Easy Anti-Cheat (Epic Online Services) Linux v2 setup/service binary.
        # Single stripped x86_64 PIE that acts as both installer and socket-activated service.
        easyanticheat_eos = pkgs.stdenv.mkDerivation (finalAttrs: {
            pname = "easyanticheat_eos";
            version = "0-unstable-2026-12-03";

            src = pkgs.fetchurl {
                url = "https://modules-cdn.eac-prod.on.epicgames.com/service/linux_x64/easyanticheat_eos_setup";
                hash = "sha256-98oWSxibiBl+2KcEG65UMQ9R2FntJoU8g3A+G+jUWAw=";
            };

            dontUnpack = true;

            nativeBuildInputs = [pkgs.autoPatchelfHook];
            buildInputs = [
                (lib.getLib pkgs.systemdMinimal)
                pkgs.libgcc
            ];

            installPhase = ''
                runHook preInstall
                install -Dm555 ${finalAttrs.src} $out/bin/easyanticheat_eos
                runHook postInstall
            '';

            meta = {
                description = "Easy Anti-Cheat (Epic Online Services) Linux v2 service";
                homepage = "https://easy.ac";
                license = lib.licenses.unfree;
                mainProgram = "easyanticheat_eos";
                platforms = ["x86_64-linux"];
            };
        });
    in {
        imports = [
            inputs.eacnix.nixosModules.default
        ];

        nixpkgs.config.nvidia.acceptLicense = true;

        eacnix = {
            enable = true;
            vendor = "bazzite";
            mode = "system";
            nvidia = {
                enable = true;
                flavor = "open";
            };
            boot.addToBootOrder = true;
        };

        # EAC Linux v2 verifies /proc/cmdline for kexec_load_disabled=1 at boot;
        # setting only the runtime sysctl causes Fortnite launch to fail.
        boot.kernelParams = [
            "sysctl.kernel.kexec_load_disabled=1"
        ];

        environment.systemPackages = [easyanticheat_eos];

        systemd.sockets.easyanticheat_eos = {
            description = "Easy Anti-Cheat (Epic Online Services) - starts the anti-cheat service when a protected game launches";
            documentation = ["https://easy.ac"];
            socketConfig.ListenSequentialPacket = "@easyanticheat_eos";
            wantedBy = ["sockets.target"];
            upheldBy = ["sockets.target"];
        };

        systemd.services.easyanticheat_eos = {
            description = "Easy Anti-Cheat (Epic Online Services)";
            documentation = ["https://easy.ac"];
            requires = ["easyanticheat_eos.socket"];
            startLimitIntervalSec = 10;
            startLimitBurst = 20;
            environment.EAC_MODE_SERVICE = "1";
            serviceConfig = {
                ExecStart = lib.getExe easyanticheat_eos;
                Type = "notify";
                NotifyAccess = "main";
                NonBlocking = true;
                TimeoutStartSec = 10;
                StateDirectory = "easyanticheat_eos";
            };
        };

        system.activationScripts.easyanticheat-eos-authorize = lib.stringAfter ["users"] ''
            if uid=$(${pkgs.coreutils}/bin/id -u ${lib.escapeShellArg config.mainUser} 2>/dev/null); then
                ${lib.getExe easyanticheat_eos} authorizeuser --uid="$uid"
            fi
        '';
    };
}
