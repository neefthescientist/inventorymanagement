#!/usr/bin/env bash

set -euo pipefail

DROGON_VERSION="${DROGON_VERSION:-v1.9.11}"
BUILD_JOBS="${BUILD_JOBS:-2}"

SOURCE_DIR="$HOME/.local/src/drogon"

echo "Installing Drogon ${DROGON_VERSION}"

sudo apt-get update

sudo apt-get install -y \
    build-essential \
    cmake \
    ninja-build \
    git \
    libjsoncpp-dev \
    uuid-dev \
    zlib1g-dev \
    libssl-dev \
    libpq-dev \
    libbrotli-dev

mkdir -p "$(dirname "$SOURCE_DIR")"

if [ ! -d "$SOURCE_DIR/.git" ]; then
    git clone \
        --branch "$DROGON_VERSION" \
        --recurse-submodules \
        https://github.com/drogonframework/drogon.git \
        "$SOURCE_DIR"
fi

git -C "$SOURCE_DIR" fetch --tags

git -C "$SOURCE_DIR" checkout "$DROGON_VERSION"

git -C "$SOURCE_DIR" submodule update \
    --init --recursive

cmake -S "$SOURCE_DIR" \
    -B "$SOURCE_DIR/build" \
    -G Ninja \
    -DCMAKE_BUILD_TYPE=Release \
    -DBUILD_EXAMPLES=OFF \
    -DBUILD_TESTING=OFF \
    -DBUILD_SHARED_LIBS=OFF

cmake --build "$SOURCE_DIR/build" \
    --parallel "$BUILD_JOBS"

sudo cmake --install "$SOURCE_DIR/build"

echo "Drogon installation complete."
