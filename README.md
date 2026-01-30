# NixOS VPS Bootstrap

For installing a flake-managed NixOS on a Hetzner VPS following the guide [here](https://wiki.nixos.org/wiki/Install_NixOS_on_Hetzner_Cloud).

Before installing make sure to do the following:
1. Match the versions in `inputs.nixpkgs.url` in the `flake.nix` and `system.stateVersion` in `configuration.nix`.
2. Update `user` and `openssh.authorizedKeys.keys` in `configuration.nix`.
3. Update `networking.hostName` in `configuration.nix` and the hostname in `flake.nix`.


