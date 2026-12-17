# SPDX-License-Identifier: Apache-2.0

{
  description = "OpenShell desktop development environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    openshell.url = "github:ai-openshell/openshell/1e9008d7a857f4681989bf3c91f2601ba3b6a216";
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };
    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # Keep the kernel on the nixpkgs revision tested by sandbox-kernels.
    sandbox-kernels.url = "github:ai-openshell/sandbox-kernels/main";
    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs:
    inputs.flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];

      imports = [
        ./nix/kernel.nix
        ./nix/rust.nix
        ./nix/devshell.nix
        ./nix/formatter.nix
        ./nix/guest.nix
        ./nix/bump
        ./nix/tmachine.nix
      ];
    };
}
