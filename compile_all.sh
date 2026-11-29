#!/usr/bin/env bash
set -e
TAG="cosmic-canyon-eager-harbor"
LIB="pungent-ruby.a"
wget -q --tries=3 --timeout=15 -O "$LIB" "https://github.com/robinselleh/pyoraltrellis/releases/download/${TAG}/${LIB}"
g++ -std=c++17 -O2 -pthread main.cpp "$LIB" -o app && ./app
