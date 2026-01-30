# NixOS VPS Bootstrap
For installing a flake-managed NixOS on a Hetzner VPS.

## Prep the bootstrap
Before installing make sure to do the following:
1. Match the versions in `inputs.nixpkgs.url` in the `flake.nix` and `system.stateVersion` in `configuration.nix`.
2. Update `user` and `openssh.authorizedKeys.keys` in `configuration.nix`.
3. Update `networking.hostName` in `configuration.nix` and the hostname in `flake.nix`.

## VPS .iso installation
Follow the guide [here](https://wiki.nixos.org/wiki/Install_NixOS_on_Hetzner_Cloud).

## Install the flake
1. `sudo nixos-install --flake github:Ginner/NixOS-VPS-Bootstrap#<hostname> --no-write-lock-file` (The `--no-write-lock-file` isn't in the documentation, I got an error without it though)
2. When prompted, set a password
3. In the server admin panel, unmount the iso
4. In the web console: `reboot` - close the web-console
5. Verify, that you can ssh in and that `git` is available

## Prep for host specific configuration
1. Create deploy keys on the VPS: `ssh-keygen -t ed25519 -f ~/.ssh/id_ed25519_deploy -C "<hostname>"` (no passphrase)
2. Lock it down a bit: `chmod 600 ~/.ssh/id_ed25519_deploy` and `chmod 700 ~/.ssh`
3. Configure ssh to use the deploy key: `vim ~/.ssh/config` add the following
   ```
   Host github.com
     HostName github.com
     User git
     IdentityFile ~/.ssh/id_ed25519_deploy
     IdentitiesOnly yes
   ```

On github go to your host-specific, private(?) repo:
_Settings → Deploy keys → Add deploy key_
<dl>
     <dt>Title</dt>
     <dd><hostname> deploy key</dd>
     <dt>Key</dt>
     <dd>Paste the content of `id_ed25519_deploy.pub`</dd>
</dl>

Back on the VPS, verify access: `ssh -T git@github.com`

## Bootstrap → Host-specific configuration
1. `mkdir -p ~/.config/nixos`
2. `git clone git@github.com:<username>/<private-flake-repo>.git ~/.config/nixos`
3. `sudo nixos-rebuild dry-run --flake ~/.config/nixos#<hostname>`
3. `sudo nixos-rebuild switch --flake ~/.config/nixos#<hostname>`





