#	/\	/\
#	\/	\/	/\
#	(	 )	\/	Home Server
#	)	(	(		~M

{ pkgs, ... }:

let
  # Reserve the owners of retained data without login or background sessions.
  archivedUser = group: uid: {
    inherit group uid;
    isSystemUser = true;
    hashedPassword = "!";
    linger = false;
  };
in
{
  imports = [
    ./hardware-configuration.nix
    ./boot.nix
    ./wireguard.nix
    ./tor.nix
  ];

  networking.hostName = "server";
  time.timeZone = "Europe/Warsaw";

  i18n.defaultLocale = "en_US.UTF-8";
  console.keyMap = "pl";

  services.logind.settings.Login.HandleLidSwitch = "ignore";
  documentation.nixos.enable = false;

  environment.systemPackages = with pkgs; [
    vim
    wget
    git
    ghostty.terminfo
  ];
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  system.stateVersion = "26.05";
  hardware.enableRedistributableFirmware = true;

  #  --  --  Security  --  --

  users.mutableUsers = false;

  users.users.echo = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "media"
    ];
    hashedPasswordFile = "/var/lib/secrets/echo.pass";
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJmN5fnFpjehHkQ2+iJhZvZy3gajCvex8iuFLdNP4ZX7 echo@server"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIP0xBC0D0BHGMuORHnZ9uZ606lW2hREyB6vr7yUQdgfN pc-windows"
    ];
  };

  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      PermitRootLogin = "no";
      KbdInteractiveAuthentication = false;
      MaxAuthTries = 3;
    };
  };

  networking.firewall = {
    enable = true;
    allowedTCPPorts = [ 22 ];
  };

  #  --  --  Optimalization  --  --

  networking.networkmanager.enable = false;

  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 50;
    priority = 100;
  };

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };

  nix.optimise.automatic = true;

  boot.tmp.cleanOnBoot = true;

  services.journald.extraConfig = "SystemMaxUse=500M";

  users.groups = {
    minecraft.gid = 987;
    hermes-mail.gid = 988;
    hermes.gid = 989;
    media.gid = 990;
    jellyfin.gid = 991;
  };
  users.users.minecraft = archivedUser "minecraft" 990;
  users.users.hermes-mail = archivedUser "hermes-mail" 991;
  users.users.hermes = archivedUser "hermes" 992;
  users.users.jellyfin = archivedUser "jellyfin" 993;

}
