{ pkgs, ... }:

let
  flakeCompat = import (builtins.fetchTarball {
    url = "https://github.com/NixOS/flake-compat/archive/5edf11c44bc78a0d334f6334cdaf7d60d732daab.tar.gz";
    sha256 = "sha256-vNpUSpF5Nuw8xvDLj2KCwwksIbjua2LZCqhV1LNRDns=";
  });

  # Pin the example flake to a Nixpkgs 26.11 revision.
  nixpkgsSource = builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/8ce6465c7afa9179ae4f6d785e1f06dc1a5a6862.tar.gz";
    sha256 = "sha256-XN5NAtLERsuB/F5DWyeUxpxILlFEHbNSUaBYOIzRJp4=";
  };
  nixpkgsFlake = (flakeCompat { src = nixpkgsSource; }).outputs;
  flakePackages = nixpkgsFlake.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in
{
  environment.systemPackages = [ flakePackages.hello ];
}
