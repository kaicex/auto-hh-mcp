#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
stage=$(mktemp -d)
mkdir -p "$stage/server"
cp mcpb/manifest.json "$stage/"
cp auto-hh.cjs "$stage/server/"
mcpb validate "$stage/manifest.json"
mcpb pack "$stage" "$PWD/Auto-HH.mcpb"
unzip -tq Auto-HH.mcpb
unzip -p Auto-HH.mcpb server/auto-hh.cjs | cmp - auto-hh.cjs
