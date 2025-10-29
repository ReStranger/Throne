{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  buildInputs = with pkgs; [
    bash
    gcc
    libx11
    qt6.qtbase
    cmake
    go
    protobuf
    qt6.qttools
    vulkan-loader
    # Note: gcc-libs-git, bash-devel-git, glibc-git, libx11-git, qt6-base-git, and others
    # AUR Git versions do not have exact equivalents in nixpkgs.
    # You would have to build those from source or overlay them if needed.
    binutils
    qtcreator
  ];
}
