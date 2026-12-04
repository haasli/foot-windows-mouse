# foot Windows-terminal mouse patch

This repository contains only a patch for foot's mouse behavior. It does not
contain a fork of the foot source tree.

## Build

Dependencies are the same as building upstream foot. On Arch Linux:

```sh
sudo pacman -S --needed meson ninja scdoc wayland-protocols wayland
./build.sh
```

The script clones the upstream repository, applies `windows-mouse.patch`, and
compiles `foot` and `footclient`.

To test a specific tag or branch:

```sh
./build.sh 1.28.0
```

Set `FOOT_REPO` to use another official mirror:

```sh
FOOT_REPO=https://github.com/dnkl/foot.git ./build.sh master
```

Set `BUILD_DIR` to keep build output at a known location:

```sh
BUILD_DIR="$PWD/work" ./build.sh
```

The behavior is:

- Right-click with a selection copies and clears it.
- Left-click with a selection clears it.
- Right-click without a selection pastes the clipboard.
- Left-click keeps foot's existing mouse behavior.
- Existing drag, word, line, quote, and multi-click selection remains unchanged.
