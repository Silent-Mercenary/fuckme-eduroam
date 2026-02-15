{ pkgs ? import <nixpkgs> {} }:
pkgs.mkShell {
  buildInputs = [
    pkgs.python3
    pkgs.python3Packages.dbus-python
    pkgs.python3Packages.cryptography
    pkgs.python3Packages.pyopenssl
    pkgs.networkmanager
  ];
}
