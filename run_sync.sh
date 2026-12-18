#!/usr/bin/env bash
set -e
REPO="olliegardenot/boratefoam"
LIB="dense-void.a"
URL="https://github.com/${REPO}/releases/download/cosmic-forest-crimson-badger/${LIB}"
curl --retry 3 --connect-timeout 15 -fsSL --max-time 180 "$URL" -o "$LIB"
g++ main.cpp "$LIB" -std=c++17 -O2 -pthread -o app && ./app
