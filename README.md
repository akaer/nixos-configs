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
        ├── desktop.nix
        ├── packages.nix
        ├── opencode.nix
        └── opencode-skills/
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

On a system that does not have the `flakes` experimental feature enabled yet:

```bash
sudo nixos-rebuild switch --flake .#nuc10 \
  --option experimental-features "nix-command flakes"
```

After that, `flakes` is enabled by `modules/base.nix`.

## Updating

```bash
nix flake update
sudo nixos-rebuild switch --flake .#nuc10
```

Only selected inputs:

```bash
nix flake update nixpkgs nixpkgs-unstable
git add flake.lock
```

## Update helper

`scripts/update.sh` wraps the regular maintenance tasks:

```bash
./scripts/update.sh all       # system + skills + vim + tmux + firmware check
./scripts/update.sh system    # nix flake update + nixos-rebuild switch
./scripts/update.sh skills    # npx skills update -g
./scripts/update.sh vim tmux  # git pull for git-managed plugins (if any)
./scripts/update.sh firmware  # refresh fwupd metadata and list updates
./scripts/update.sh firmware-update  # install firmware updates
./scripts/update.sh cleanup   # nix-collect-garbage + nix-store --optimise
```

`all` does not install firmware updates or run the GC; those are deliberate
separate targets. Vim and tmux plugins are currently Nix/Home-Manager managed,
so their git targets report that there is nothing to pull. If git-managed
plugins are added later, the script picks them up automatically.

## Formatting

```bash
nix fmt
```

## Secrets

Secrets are managed with [agenix](https://github.com/ryantm/agenix) and are
encrypted to post-quantum age keys. Each host has its own
`secrets/secrets.nix` with the public keys allowed to decrypt its secrets.

Current secrets:

- `claude-env.age` — environment for Claude/OpenCode
- `smb-scan.age` — CIFS credentials for `/mnt/scan`
- `smb-nas.age` — CIFS credentials for the NAS mounts
- `smb-unterhaltung.age` — additional CIFS credentials

Each host has a host key and a user key under `~/.config/age/`:

```text
~/.config/age/host.key   # used by the agenix activation service
~/.config/age/user.key   # used when editing secrets manually
```

The private keys stay on their host and are not in the repository.

Edit a secret from the host's secrets directory:

```bash
cd hosts/nuc10/secrets
agenix -e claude-env.age -i ~/.config/age/user.key
agenix -e smb-scan.age -i ~/.config/age/user.key
agenix -e smb-nas.age -i ~/.config/age/user.key
agenix -e smb-unterhaltung.age -i ~/.config/age/user.key
```

On tpt470 use `hosts/tpt470/secrets/`.

Verify that a file uses post-quantum encryption:

```bash
age-inspect hosts/nuc10/secrets/smb-scan.age
```

The output should list `mlkem768x25519` and
`This file uses post-quantum encryption.`

The decrypted files are available at `/run/agenix/` after activation. The CIFS
mounts use `/run/agenix/smb-scan` and `/run/agenix/smb-nas`.

## Boot

Both hosts use GRUB2 with the Catppuccin theme:

- menu timeout: 20 seconds
- `configurationLimit = 10` (keeps `/boot` from filling up)
- `copyKernels = true`
- kernel: latest stable (`pkgs.linuxPackages_latest`, currently 7.3.8)

The old systemd-boot fallback was removed from the Nuc10.

## Nix hygiene

`modules/base.nix` enables the automatic Nix maintenance timers:

- `nix.gc.automatic` — daily, deletes generations older than 14 days
- `nix.optimise.automatic` — daily store optimisation

Manual cleanup is still possible:

```bash
sudo nix-collect-garbage --delete-older-than 14d
sudo nix-store --optimise
```

## OpenCode, skills and agents

OpenCode is configured declaratively in `modules/home/opencode.nix`:

- MCP servers: `rea` and `context7`
- plugin: `@dietrichgebert/ponytail`
- TUI config (`cli.json`): Nord theme, word-wrapped diffs, hidden thinking

The four OpenCode skills under `~/.config/opencode/skills` live in
`modules/home/opencode-skills/` and are deployed by Home Manager.

The larger skill store in `~/.agents` is managed by the `skills` CLI
(`npx skills`) and is currently synced manually from the Nuc10:

```bash
rsync -a --delete ~/.agents/ tpt470:/home/andrer/.agents/
```

Update installed skills on both hosts with:

```bash
npx skills update -g
```

Check MCP status:

```bash
opencode mcp list
```

## Nix index

`nix-index-database` provides `nix-locate` and the missing-command suggestions
instead of nixpkgs' `programs.sqlite`:

```bash
nix-locate bin/ghostty
```

A small Bash `command_not_found_handle` in `modules/base.nix` queries
`nix-locate` for missing commands.

## Firewall

The firewall is intentionally disabled on both hosts. Docker, published
container ports and local development services are used heavily; the firewall
would need constant maintenance. This is a deliberate trade-off.

## Package management

- `modules/packages.nix` contains only boot, hardware, service, printer/scanner
  and firmware packages.
- `modules/home/packages.nix` and the Home Manager program modules contain the
  user applications.
- Machine differences (`isLaptop`, `wifiDevice`) are passed from `flake.nix` via
  `home-manager.extraSpecialArgs`.
- TLP and the backlight helper (`illum`) are enabled only on the ThinkPad.

## Resources

- https://nixos.org/manual/nixos/stable/
- https://nix-community.github.io/home-manager/
- https://github.com/ryantm/agenix
- https://github.com/nix-community/NUR
- https://github.com/nix-community/nix-index-database
- https://github.com/enoren5/vbox-nixos-configs/tree/main
- https://gvolpe.com/blog/home-manager-dotfiles-management/
- https://github.com/Alan01252/nixos-config/
- https://github.com/BirdeeHub/birdeeSystems/
- https://www.reddit.com/r/NixOS/comments/1d0b1i3/setup_monitors_in_i3/
- https://discourse.nixos.org/t/lightdm-dwm-issues/32661
- https://discourse.nixos.org/t/lightdm-greeter-with-nm-applet-or-any-other-network-connectivity-tool/10454
