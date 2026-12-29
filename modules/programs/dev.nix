{...}: {
    flake.modules.nixos.base = {pkgs, ...}: {
        environment.systemPackages = with pkgs; [
            # Development
            lazydocker
            devenv
            lazygit
            stdenv
            gnumake
            tree-sitter
            cmake
            leetgo

            # Compiling/Languages
            typst
            clang-tools
            python3
            uv
            texliveFull
            lua
            cargo
            rustc
            nodejs_22
            gcc
            ghc
            elixir

            # Editors
            arduino-ide
            zed-editor
            antigravity
        ];
    };
}
