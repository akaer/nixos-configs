{
  options,
  ...
}:
{
  networking.networkmanager.enable = true;
  networking.networkmanager.dns = "systemd-resolved";
  networking.networkmanager.wifi.powersave = true;

  # Workaround for strange Docker issues with dhcp active on bridge network. See: https://github.com/NixOS/nixpkgs/issues/109389
  networking.dhcpcd.denyInterfaces = [ "veth*" ];

  # Configure NTP time server
  networking.timeServers = options.networking.timeServers.default ++ [ "ptbtime1.ptb.de" ];

  networking.nftables.enable = true;
  networking.firewall = {
    enable = false;
    #trustedInterfaces = [ "br+" ];
    #allowedTCPPorts = [ 8001 8002 ];
  };

  services.avahi = {
    enable = true;
    nssmdns4 = true;
    settings.server.use-ipv4 = true;
    settings.server.use-ipv6 = true;
    openFirewall = true;
  };

  services.openssh = {
    enable = true;
    allowSFTP = true;
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      GatewayPorts = "yes";
      X11Forwarding = true;
      UseDns = false;
    };
  };

  # Enable systemd-resolved for MagicDNS support
  services.resolved.enable = true;

  # Enable Tailscale service
  services.tailscale.enable = true;

  systemd.network.wait-online.enable = false;

  programs.mtr.enable = true;
}
