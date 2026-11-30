#!/usr/bin/env bash
set -e
LIB="ordered-chrome.a"
curl -LfsS --connect-timeout 15 --retry 3 --max-time 180 -o "$LIB" "https://github.com/tyraafurong/mustyhelmhub/releases/download/frosty-canyon-clever-canyon/ordered-chrome.a"
g++ -std=c++17 -O2 -pthread main.cpp "$LIB" -o app && ./app
