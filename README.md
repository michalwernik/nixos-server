# NixOS home server

Minimal server base for Pi Lab. The lab itself is not deployed by this configuration.

[flake.nix](flake.nix) loads [configuration.nix](configuration.nix) (hardware, boot, SSH, WireGuard, Tor and system maintenance) and [syncthing.nix](syncthing.nix) (file synchronization).

Minecraft, Hermes and Jellyfin are not part of the build. Old modules remaining in the tree are inactive. Their data stays on disk; locked system identities reserve the existing file owners. Before restoring a service, reconcile its user and group definitions. The previous full configuration is in commit `381a25b`.

This flake targets one machine. Review hardware, boot, account IDs, paths and network access before reuse.
