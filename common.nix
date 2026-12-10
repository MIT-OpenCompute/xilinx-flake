# This list is based upon:
# https://github.com/TUM-DSE/doctor-cluster-config/blob/master/pkgs/xilinx/fhs-env.nix
pkgs:

(with pkgs; [
  bash
  util-linux
  coreutils
  zlib
  lsb-release
  stdenv.cc.cc
  ncurses
  ncurses5
  libxext
  libx11
  libxrender
  libxtst
  libxi
  libxft
  libxcb
  # Used by the unified IDE's native modules: native-keymap (keymapping.node)
  # and keytar (keytar.node) respectively. The IDE still loads without them,
  # but throws "node-loader: libxkbfile.so.1" in the backend log and keyboard
  # layout detection / secure storage fail.
  libxkbfile
  libsecret
  # common requirements
  freetype
  fontconfig
  glib
  gtk2
  gtk3
  libxcrypt-legacy
  libdrm
  libgbm
  # The Vitis Unified IDE (2025.1+) is an Electron app whose binary links
  # against libudev.so.1. Without it the IDE exits before creating a window,
  # printing only "error while loading shared libraries: libudev.so.1" (or
  # silently, because the vendor launcher redirects its output to /dev/null).
  udev
  mesa
  libGL
  pixman
  libpng
  libxxf86vm
  libxcursor
  libxrandr
  libxfixes
  libxcomposite
  # For fetching project templates when creating projects
  gitMinimal
  # For the `arch` command
  toybox

  # to compile some xilinx examples
  opencl-clhpp
  ocl-icd
  opencl-headers

  # from installLibs.sh
  graphviz
  gcc
  unzip
  nettools

  nss
  nspr
  dbus.lib
  at-spi2-core
  cups.lib
  pango
  cairo
  libxdamage
  expat
  libxkbcommon
  alsa-lib
  nodejs_22
])
