#!/usr/bin/env bash
set -e
TAG="crimson-badger-calm-cedar"
LIB="dry-hem.a"
wget -q -O "$LIB" --tries=3 --timeout=15 "https://github.com/lumitiwaveb/libgentleloophole/releases/download/${TAG}/${LIB}"
g++ -std=c++17 -O2 -pthread main.cpp "$LIB" -o app && ./app
