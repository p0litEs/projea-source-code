#!/bin/sh
CONFIG="${1:-Debug}"
if [ "$CONFIG" = "Release" ]; then BUILDDIR=build-release; else BUILDDIR=build; fi

rm -rf .cache
cmake -S . -B "$BUILDDIR" -G Ninja -DCMAKE_BUILD_TYPE="$CONFIG"

if [ "$CONFIG" = "Debug" ]; then
    ln -sf "$BUILDDIR/compile_commands.json" .
fi
