#!/bin/sh
set -eu

GKI_ROOT=$(CDPATH= cd -- "$(dirname "$0")/../.." && pwd)
SOURCE_DIR="$GKI_ROOT/KernelSU"

case "${1-}" in
    -h|--help)
        echo "Usage: $0 [--cleanup | -h | --help]"
        echo "The FinaSU revision is pinned by the KernelSU submodule."
        exit 0
        ;;
    --cleanup)
        if [ -L "$GKI_ROOT/drivers/kernelsu" ]; then
            rm "$GKI_ROOT/drivers/kernelsu"
            echo "[+] Removed the generated FinaSU kernel symlink."
        else
            echo "[+] No generated FinaSU kernel symlink to remove."
        fi
        exit 0
        ;;
    "")
        ;;
    *)
        echo "Usage: $0 [--cleanup | -h | --help]"
        echo "The FinaSU revision is pinned by the KernelSU submodule."
        exit 2
        ;;
esac

git -C "$GKI_ROOT" submodule sync KernelSU
git -C "$GKI_ROOT" submodule update --init KernelSU

cd "$GKI_ROOT"
exec sh "$SOURCE_DIR/kernel/setup.sh" --dir "$SOURCE_DIR"