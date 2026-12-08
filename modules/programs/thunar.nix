{
    flake.modules.nixos.thunar = {pkgs, ...}: {
        programs.thunar = {
            enable = true;
            plugins = with pkgs; [
                file-roller
                xarchiver
                thunar-archive-plugin
                thunar-volman
                thunar-media-tags-plugin
                xfce4-exo
            ];
        };

        services.tumbler.enable = true;
        services.resolved.enable = true;
    };

    flake.modules.homeManager.thunar = {pkgs, ...}: let
        thunar-zoxide = pkgs.writeShellApplication {
            name = "thunar-zoxide";
            runtimeInputs = with pkgs; [
                gnused
                rofi
                util-linux
                zoxide
            ];
            text = ''
                dir=$(zoxide query -l | sed "s|^$HOME|~|" | rofi -dmenu -i -p "zoxide" -theme-str 'listview { columns: 1; lines: 8; }') || exit 0
                [ -n "$dir" ] || exit 0
                dir="''${dir/#\~/$HOME}"
                [ -d "$dir" ] || exit 1
                zoxide add "$dir"
                setsid -f thunar "$dir" </dev/null >/dev/null 2>&1
            '';
        };
    in {
        home.packages = [thunar-zoxide];

        xfconf = {
            enable = true;
            settings.thunar = {
                "misc-open-new-window-as-tab" = true;
                "misc-switch-to-new-tab" = true;
            };
        };
    };
}
