{
  lib,
  stdenv,
  wdlSource,
  pkg-config,
  cairo,
  fontconfig,
  freetype,
  gdk-pixbuf,
  glib,
  libGL,
  libdrm,
  libepoxy,
  gtk3,
  libX11,
  libdecor,
  libxkbcommon,
  libxcb,
  pango,
  wayland,
  wayland-protocols,
  wayland-scanner,
  xcbutilimage,
  xcbutilkeysyms,
  xcbutilrenderutil,
  xcbutilwm,
  xwayland,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "swell-wayland";
  version = "unstable-${lib.substring 0 8 wdlSource.lastModifiedDate}-${wdlSource.shortRev}";

  # GitHub's PR test merge, pinned and hashed by flake.lock.
  src = wdlSource;

  postPatch = ''
    # Nixpkgs ships the core protocol XML with the scanner, not libwayland.
    substituteInPlace WDL/swell/Makefile \
      --replace-fail '$(shell $(PKG_CONFIG) --variable=pkgdatadir wayland-client)/wayland.xml' \
        '${wayland-scanner}/share/wayland/wayland.xml'
    substituteInPlace WDL/swell/swell-xwayland-bridge.cpp \
      --replace-fail '"Xwayland", socket_path.name' '"${xwayland}/bin/Xwayland", socket_path.name'
  '';

  nativeBuildInputs = [pkg-config wayland-scanner];
  buildInputs = [
    cairo
    fontconfig
    freetype
    gdk-pixbuf
    glib
    libGL
    libdrm
    libepoxy
    libxcb
    libX11
    libdecor
    libxkbcommon
    gtk3
    pango
    wayland
    wayland-protocols
    xcbutilimage
    xcbutilkeysyms
    xcbutilrenderutil
    xcbutilwm
  ];

  makeFlags = [
    "-C"
    "WDL/swell"
    "WAYLAND=1"
  ];

  installPhase = ''
    runHook preInstall
    mkdir -p $out/lib
    cp WDL/swell/libSwell.so $out/lib/
    runHook postInstall
  '';

  # Runtime imports use dlopen, so the linker cannot retain their library paths.
  # Add them after fixup has finished stripping unused RPATH entries.
  postFixup = ''
    patchelf --add-rpath '${lib.makeLibraryPath finalAttrs.buildInputs}' "$out/lib/libSwell.so"
  '';

  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
  installCheckPhase = ''
    runHook preInstallCheck
    # Exercise the generated runtime imports with the installed library's RPATH,
    # without opening a display or touching REAPER's settings.
    for group in fonts pixbuf gdk wlclient wayland xwayland; do
      cat > check-imports.cpp <<EOF
    #define SWELL_DEFINE_IMPORTS
    #include "$group-imports.h"
    int main() { return swell_load_$group() ? 0 : 1; }
    EOF
      $CXX check-imports.cpp -I WDL/swell -I WDL/swell/build/imports \
        -Wl,-rpath,"$(patchelf --print-rpath "$out/lib/libSwell.so")" \
        -ldl -o check-imports
      env -u LD_LIBRARY_PATH ./check-imports
    done
    runHook postInstallCheck
  '';

  meta = {
    description = "Experimental native-Wayland SWELL library for REAPER";
    homepage = "https://github.com/justinfrankel/WDL";
    changelog = "https://github.com/justinfrankel/WDL/pull/40";
    platforms = lib.platforms.linux;
  };
})
