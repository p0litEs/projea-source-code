#!/bin/sh
CONFIG="${1:-Debug}"
DEV=
case "$CONFIG" in
    Release)    BUILDDIR=build-release; DEV=OFF ;;
    devRelease) BUILDDIR=build-release; DEV=ON ;;
    *)          BUILDDIR=build ;;
esac

if [ -n "$DEV" ] && [ -f "$BUILDDIR/CMakeCache.txt" ] \
   && [ "$(sed -n 's/^PROJECA_DEV:BOOL=//p' "$BUILDDIR/CMakeCache.txt")" != "$DEV" ]; then
    cmake -B "$BUILDDIR" -DPROJECA_DEV="$DEV" || exit 1
fi

cmake --build "$BUILDDIR"
