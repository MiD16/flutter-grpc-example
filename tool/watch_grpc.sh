#!/usr/bin/env bash
set -e

PROTO_DIR=protos

echo "👀 Watching .proto files for changes..."

while inotifywait -e modify,create,delete $PROTO_DIR; do
  echo "🔄 Proto change detected, regenerating..."
  ./tool/generate_grpc.sh
done
