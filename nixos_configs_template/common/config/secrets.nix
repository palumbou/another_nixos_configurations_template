{ pkgs, ... }:

{
  imports =
    [
      # sops-nix pinned to a specific commit for reproducibility and supply-chain safety.
      # To update: pick a commit from https://github.com/Mic92/sops-nix/commits/master and run
      #   nix-prefetch-url --unpack https://github.com/Mic92/sops-nix/archive/<commit>.tar.gz
      "${builtins.fetchTarball {
        url = "https://github.com/Mic92/sops-nix/archive/d5abe5e53200ad48254e8e6bd95e6cef94e66577.tar.gz";
        sha256 = "0ih5smbbw9b0qkx2169xqaq7brdbx7xayj5zcwv7aq0df713z7ys";
      }}/modules/sops"
    ];

  # Every host decrypts secrets with the age key derived from its own SSH host
  # key: no extra key material to generate or distribute on the machines.
  # Who can decrypt what is defined in .sops.yaml at the repository root.
  sops.age.sshKeyPaths = [ "/etc/ssh/ssh_host_ed25519_key" ];

  # Tools for editing and managing secrets
  environment.systemPackages = [
    pkgs.sops       # CLI/editor for the encrypted secrets files
    pkgs.age        # Encryption backend used by sops
    pkgs.ssh-to-age # Derives a host's age public key from its SSH host key
  ];
}
