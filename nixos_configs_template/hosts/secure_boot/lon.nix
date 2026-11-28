# Lanzaboote source definition
# This file defines the source for the Lanzaboote project
# https://github.com/nix-community/lanzaboote
#
#
# Pinned release: v1.2.0

{
  lanzaboote = builtins.fetchTarball {
    url = "https://github.com/nix-community/lanzaboote/archive/refs/tags/v1.2.0.tar.gz";
    sha256 = "0syvqpi77ia1vd189658g53mqjgw7i39zym2r0g7asdjkrz0mgmj";
  };
}
