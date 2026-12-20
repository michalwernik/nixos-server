# NixOS home server

I use this flake to manage a home server running Syncthing and a modded Minecraft server. The `server` configuration also includes a Hermes Agent setup, currently paused.

## How the modules fit together

Start with [flake.nix](flake.nix). Its module list shows which services are part of the build. For example, the active Minecraft configuration is [minecraft-cisco.nix](minecraft-cisco.nix), not `minecraft.nix`.

| File | Role |
| --- | --- |
| [configuration.nix](configuration.nix) | Base system and imports for hardware, boot and networking |
| [syncthing.nix](syncthing.nix) | File synchronization |
| [minecraft-cisco.nix](minecraft-cisco.nix) | Modded server configuration using `nix-minecraft` |
| [hermes/](hermes/) and [hermes-paused.nix](hermes-paused.nix) | Agent configuration and the override that keeps it paused |

## Reusing a module

This is a configuration for one machine, not a deployment template. Copy the module you need into your own flake and review its dependencies, paths, network settings and access rules before enabling it. The hardware and boot settings are specific to this host.
