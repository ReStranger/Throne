#!/usr/bin/env bash
srcdir=$(pwd)

mkdir -p build
cp srslist.h build
cd ./core/server || exit
export GOBIN="${srcdir}/bin"
export PATH="${PATH}:${GOBIN}"
go install google.golang.org/protobuf/cmd/protoc-gen-go@latest
go install github.com/chai2010/protorpc/protoc-gen-protorpc@latest
cd gen || exit
protoc -I . --go_out=. --protorpc_out=. libcore.proto

cd ../../.. && pwd

cmake -B build -S . \
        -D CMAKE_BUILD_TYPE=Release \
        -W no-dev
cmake --build build -j"$(nproc --all)"
