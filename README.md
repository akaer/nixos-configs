# NixOS configuration

NixOS configurations for the two machines `nuc10` (desktop) and `tpt470`
(ThinkPad), managed as a single flake. Shared settings live in `modules/`, the
host directories only contain the machine-specific differences.

## Layout

```text
.
├── flake.nix
├── flake.lock
├── hosts/
│   ├── nuc10/
│   │   ├── default.nix
│   │   ├── hardware-configuration.nix
│   │   └── secrets/
│   └── tpt470/
│       ├── default.nix
│       ├── hardware-configuration.nix
│       └── secrets/
└── modules/
    ├── common.nix
    ├── base.nix
    ├── network.nix
    ├── desktop.nix
    ├── virtualisation.nix
    ├── packages.nix
    ├── overlays.nix
    └── home/
        ├── default.nix
        ├── shell.nix
        ├── apps.nix
        └── desktop.nix
```

## Cloning

```bash
git clone git@github.com:akaer/nixos-configs.git ~/nixos
cd ~/nixos
```

## Switching a host

All inputs are pinned in `flake.lock`, so no channels are needed:

```bash
sudo nixos-rebuild switch --flake .#nuc10
sudo nixos-rebuild switch --flake .#tpt470
```

On the first switch the running system does not have the `flakes` experimental
feature enabled yet. Use:

```bash
sudo nixos-rebuild switch --flake .#nuc10 \
  --option experimental-features "nix-command flakes"
```

After that, `flakes` is enabled by `modules/base.nix` and the shorter command
works.

## Updating

```bash
nix flake update
sudo nixos-rebuild switch --flake .#nuc10
```

To update only some inputs:

```bash
nix flake update nixpkgs nixpkgs-unstable
git add flake.lock
```

## Formatting

```bash
nix fmt
```

## Secrets

Secrets are managed with [agenix](https://github.com/ryantm/agenix). Each host
has its own `secrets/secrets.nix` with the public keys allowed to decrypt its
secrets.

Edit a secret from the host's secrets directory:

```bash
cd hosts/nuc10/secrets
agenix -e claude-env.age
```

Or without the CLI installed:

```bash
nix run github:ryantm/agenix -- -e claude-env.age
```

The decrypted files are available at `/run/agenix/` after activation.

## Cleanup

```bash
sudo nix-collect-garbage -d
sudo nix-store --optimise
```

## Structure notes

- `modules/common.nix` imports all shared system modules.
- `hosts/<host>/default.nix` contains only boot loader, LUKS device, hostname,
  Bluetooth, secrets and other machine-specific settings.
- `modules/home/` contains the shared Home Manager configuration. The
  differences between the two machines (`isLaptop`, `wifiDevice`) are passed
  from `flake.nix` via `home-manager.extraSpecialArgs`.
- The package lists are intentionally still in `modules/packages.nix` and
  `modules/home/default.nix`; moving user packages from the system profile to
  Home Manager is a separate step.
- Flake-based systems do not ship nixpkgs' `programs.sqlite`, so
  `command-not-found` is disabled. Add `nix-index-database` if you want the
  package suggestions back.

## Resources

- https://nixos.org/manual/nixos/stable/
- https://nix-community.github.io/home-manager/
- https://github.com/ryantm/agenix
- https://github.com/nix-community/NUR
- https://github.com/enoren5/vbox-nixos-configs/tree/main
- https://gvolpe.com/blog/home-manager-dotfiles-management/
- https://github.com/Alan01252/nixos-config/
- https://github.com/BirdeeHub/birdeeSystems/
- https://www.reddit.com/r/NixOS/comments/1d0b1i3/setup_monitors_in_i3/
- https://discourse.nixos.org/t/lightdm-dwm-issues/32661
- https://discourse.nixos.org/t/lightdm-greeter-with-nm-applet-or-any-other-network-connectivity-tool/10454
