{
    flake.modules.homeManager.swaync = {pkgs, ...}: {
        services.swaync = {
            enable = true;

            settings = {
                positionX = "right";
                positionY = "top";
                layer = "overlay";
                control-center-layer = "top";
                layer-shell = true;
                cssPriority = "user";
                notification-2fa-action = true;
                notification-inline-replies = false;
                timeout = 10;
                timeout-low = 5;
                timeout-critical = 0;
                hide-on-action = true;
                fit-to-screen = true;
                widgets = [
                    "title"
                    "dnd"
                    "notifications"
                ];
            };

            style = ''
                @import url("file://${pkgs.swaynotificationcenter}/etc/xdg/swaync/style.css");

                :root {
                    --cc-bg: rgba(36, 39, 58, 0.92);
                    --noti-border-color: #8aadf4;
                    --noti-bg: 36, 39, 58;
                    --noti-bg-alpha: 0.95;
                    --noti-bg-darker: #1e2030;
                    --noti-bg-hover: #363a4f;
                    --noti-bg-focus: rgba(54, 58, 79, 0.8);
                    --noti-close-bg: #363a4f;
                    --noti-close-bg-hover: #494d64;
                    --text-color: #cad3f5;
                    --text-color-disabled: #8087a2;
                    --bg-selected: #8aadf4;
                    --border-radius: 5px;
                }

                .notification-row .notification-background .notification.critical {
                    border-color: #f5a97f;
                }

                .notification-row .notification-background .notification .notification-action > button {
                    background: var(--noti-bg-darker);
                    border: var(--border);
                }

                .notification-row .notification-background .notification .notification-action > button:hover {
                    background: var(--noti-bg-hover);
                }
            '';
        };
    };
}
