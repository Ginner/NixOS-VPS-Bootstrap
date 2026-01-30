{ pkgs, ... }:

{
  nix.settings = {
    experimental-features = "nix-command flakes";
  };

  environment.systemPackages = with pkgs; [
    git
    vim
  ];

  fileSystems."/" = {
    device = "/dev/disk/by-label/nixos";
    fsType = "ext4";
  };
  fileSystems."/boot" = {
    device = "/dev/disk/by-label/boot";
    fsType = "ext4";
  };
  swapDevices = [
    { device = "/dev/disk/by-label/swap"; }
  ];

  time.timeZone = "Europe/Copenhagen";
  i18n.defaultLocale = "en_US.UTF-8";
  console.keyMap = "dk";

  boot.loader.grub.enable = true;
  boot.loader.grub.device = "/dev/sda";
  boot.initrd.availableKernelModules = [
    "ahci"
    "xhci_pci"
    "virtio_pci"
    "virtio_scsi"
    "sd_mod"
    "sr_mod"
    "ext4"
  ];

  users.users = {
    root.hashedPassword = "!";  # Disable root login
    ginner = {
      isNormalUser = true;
      extraGroups = [ "wheel" ];
      openssh.authorizedKeys.keys = [
        "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABgQDeQHdUbtzHloilqWAyfgT5uZ3+EnRzhgRqV/Whhrd+mMs8AFa1e1cIGsS/ncftjiDsJLsYu+7aT9dnpujykBnEeet4KrS+X3WNjTsg/KHP1MsFWCHpzuzIYl2NmylKTTGXmG4R4xabbkwhIIHwg+7ksicVawyc9m+Z17OYI6jRBYDXDUB6bccRpreza/LA57NlWzJPCy2Qv7fanEJHBSi5xKuaJ6V5a6cKd7B8GpD/S2vjwh1iq4cA2gUiyrUIwSZi3+Js9onY/NkI5eOyzsZVbPDEGdoZ+mI/iz0GYRNDQdwf+FfHnW9oWuYFem9TixUdiQzM1O350VkoCfas+Fz6RV8ylxkFnGyp6oigmX1zZJR8/hMmf67DxvfmR/gt+CeoLJ2txR09rs5lpfPGkA5bLUjAzxEGY5QBw/6hX/YAHETu2x5lIRda0aC52UV/nsRVPHKAwtjAxTvAZ+Ka9Frt7h+EZYm62+qr/RE0ub2HQRJZkBZH3bn0h4oRDLJH0q8="
      ];
    };
  };

  security.sudo.wheelNeedsPassword = false;

  services.openssh = {
    enable = true;
    settings = {
      PermitRootLogin = "no";
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
    };
  };

  # SSH port - Important
  networking.firewall.allowedTCPPorts = [ 22 ];

  networking.hostName = "ICARUS";

  system.stateVersion = "25.05";
}
