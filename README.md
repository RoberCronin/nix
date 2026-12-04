# NixOS and Home Manager configuration

Personal NixOS (`nixos-26.05`) and Home Manager configuration using `flake-parts`, `import-tree`, and the dendritic pattern (`./modules/hosts/<host>/default.nix`).

## Hosts

- `desktop`
- `laptop`
- `tablet`
- `server`

## Usage

Rebuild NixOS:

```bash
sudo nixos-rebuild switch --flake .#<host>
```

Rebuild Home Manager:

```bash
home-manager switch -b backup --flake .#<host>
```

## Docs

- [UOregon eduroam setup](docs/nixos-uoregon-eduroam-setup.md)

## TODO

- Add a `default` host for quick setup on new machines.
