#!/usr/bin/env bash
set -e

PROTO_DIR=protos
OUT_DIR=lib/generated

mkdir -p $OUT_DIR

protoc \
  --dart_out=grpc:$OUT_DIR \
  -I $PROTO_DIR \
  $PROTO_DIR/*.proto

echo "✅ gRPC Dart code generated"
