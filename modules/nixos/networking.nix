{ pkgs, hostname, ... }:

{
  networking = {
    hostName = hostname;
    networkmanager.enable = true;
    firewall.enable = true;
  };

  # Serviço do Pritunl Client
  systemd.packages = [ pkgs.pritunl-client ];
  systemd.targets.multi-user.wants = [ "pritunl-client.service" ];
}
