{ lib, ... }:
{
  services.watt = {
    enable = lib.mkDefault true;
    settings = lib.importTOML ./config.toml;
    extraFlags = [ "-qq" ];
  };

  # nixos-hardware enables this service
  services.tlp.enable = lib.mkForce false;
}
