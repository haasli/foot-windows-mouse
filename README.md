# foot Windows-terminal mouse patch

This repository contains only a patch for foot's mouse behavior. It does not
contain a fork of the foot source tree.

## What it changes

- Right-click with a selection copies it and clears the selection.
- Left-click with a selection clears the selection.
- Right-click without a selection pastes the clipboard.
- Left-click keeps foot's existing behavior.
- Drag selection and double-, triple-, and quadruple-click selection are unchanged.

This repository does not ship foot source code. The build script clones the
upstream foot repository, applies `windows-mouse.patch`, and compiles it.

## Ubuntu / Debian

Install the build dependencies:

```sh
sudo apt update
sudo apt install -y git build-essential meson ninja-build pkg-config \
  wayland-protocols libwayland-dev libpixman-1-dev libxkbcommon-dev \
  libfontconfig1-dev libfreetype6-dev libharfbuzz-dev \
  libutf8proc-dev scdoc
```

Clone this repository and build the default `master` branch:

```sh
git clone https://github.com/haasli/foot-windows-mouse.git
cd foot-windows-mouse
./build.sh
```

The script prints the full paths to the resulting binaries. By default, foot
is built in a temporary directory. Test the binary before installing it:

```sh
<build-directory>/foot/build/foot
```

To install it system-wide under `/usr/local`, run Meson's install command
from the printed build directory:

```sh
sudo meson install -C <build-directory>/foot/build
```

Close existing foot windows and start `/usr/local/bin/foot`.

Ubuntu/Debian package names for some optional terminal features may differ;
the upstream foot build will report missing dependencies if any package is
still absent.

## Arch Linux

Install the build dependencies:

```sh
sudo pacman -S --needed git base-devel meson ninja scdoc pkgconf \
  wayland wayland-protocols libxkbcommon pixman fontconfig freetype2 \
  harfbuzz fcft tllist
```

Clone this repository and build:

```sh
git clone https://github.com/haasli/foot-windows-mouse.git
cd foot-windows-mouse
./build.sh
```

To test and install the resulting binary:

```sh
<build-directory>/foot/build/foot
sudo meson install -C <build-directory>/foot/build
```

If installing over a packaged Arch build, use Arch package management such as
a PKGBUILD for a durable and upgrade-safe installation. Meson installation
places files under `/usr/local` by default, leaving the distribution package
under `/usr` intact.

## Build options

Build a specific upstream tag or branch:

```sh
./build.sh 1.28.0
./build.sh master
```

Use another upstream mirror:

```sh
FOOT_REPO=https://github.com/dnkl/foot.git ./build.sh master
```

Keep the clone and build in a known directory:

```sh
BUILD_DIR="$PWD/work" ./build.sh
```

`BUILD_DIR/foot` must be an empty or new checkout location for each fresh
clone.

## Manual builds

GitHub Actions builds are manual only. Start one from the repository's
**Actions** tab and enter an upstream foot branch or tag. The default is
`master`.

Each successful run uploads `foot`, `footclient`, and text files containing
the upstream commit and version. These artifacts preserve a usable historical
build for the selected upstream source.

Artifacts are retained according to the repository's Actions artifact
retention setting. If upstream foot changes and the patch no longer applies,
the build fails instead of publishing an incorrect binary.
