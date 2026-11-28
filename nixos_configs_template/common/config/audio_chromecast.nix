{ ... }:
{
  # The former backend was removed from NixOS 26.11.
  warnings = [
    "Chromecast audio support is temporarily unavailable on NixOS 26.11: pulseaudio-dlna was removed and a compatible replacement backend has not yet been integrated. This module does not enable services or open firewall ports."
  ];
}
