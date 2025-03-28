{
  description = "A dev shell for Hubris.";

  inputs = {
    flake-utils.url = "github:numtide/flake-utils";
    # TODO: Move back to nixos-unstable once humility update is merged.
    #nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs.url = "github:saronic-technologies/nixpkgs/nixos-unstable-humility";
    rust-overlay.url = "github:oxalica/rust-overlay";
  };

  outputs = inputs@{ flake-utils, nixpkgs, rust-overlay, ... }:
  flake-utils.lib.eachDefaultSystem (system:
  let
    inherit (nixpkgs) lib;
    pkgs = import nixpkgs {
      inherit system;
      overlays = [
        rust-overlay.overlays.default
      ];
    };
    toolchain = pkgs.rust-bin.fromRustupToolchainFile ./rust-toolchain.toml;
  in
  {
    devShells = {
      default = pkgs.mkShell {
        packages = with pkgs; [
          bzip2
          cargo-readme
          gcc-arm-embedded
          humility
          libftdi1
          libusb1
          openocd
          rustup
          toolchain
        ];
      };
    };
  });
}
