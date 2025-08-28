#!/bin/bash

# Build script for Shards Tree-sitter grammar
# This script generates the parser and builds the WASM module for Zed

set -e

echo "Building Shards Tree-sitter grammar..."

cd grammars/shards

# Install dependencies if needed
if [ ! -d "node_modules" ]; then
    echo "Installing npm dependencies..."
    npm install
fi

# Generate the parser
echo "Generating Tree-sitter parser..."
npx tree-sitter generate

# Build WASM module for Zed
echo "Building WASM module..."
npx tree-sitter build-wasm

echo "Build complete!"
echo "You can now install this extension in Zed using 'Install Dev Extension'"