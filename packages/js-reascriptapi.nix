{
  lib,
  stdenv,
  fetchFromGitHub,
  pkg-config,
  gtk3,
}: let
  host = stdenv.hostPlatform;
  suffix = lib.optionalString (host.isDarwin && host.isAarch64) "ARM";
  platformFlags =
    if host.isDarwin
    then "js_ReaScriptAPI_ObjC.mm WDL/swell/swell-modstub.mm -dynamiclib -undefined dynamic_lookup -framework AppKit -framework Cocoa"
    else ''WDL/swell/swell-modstub-generic.cpp -shared -Wl,-z,defs $("$PKG_CONFIG" --cflags --libs gtk+-3.0)'';
  plugin = "reaper_js_ReaScriptAPI64${suffix}${host.extensions.sharedLibrary}";
in
  stdenv.mkDerivation {
    pname = "reaper-js-reascriptapi";
    version = "1.310";

    # The separate ReaExtensions distribution repository has older sources.
    src = fetchFromGitHub {
      owner = "juliansader";
      repo = "js_ReaScriptAPI";
      rev = "52b2f2c6eae11437acabbd7a1e6017820cfb6ee3";
      hash = "sha256-QdBzVwvi0JpKBUVyVNrTzIPlmLAEr3PemdaRoW+oVD8=";
    };

    nativeBuildInputs = lib.optional host.isLinux pkg-config;
    buildInputs = lib.optional host.isLinux gtk3;

    # TARGET_OS_MAC is also defined on modern macOS. The bundled libraries
    # use it to select classic Mac fallbacks (a dummy fdopen and <fp.h>).
    postPatch = lib.optionalString host.isDarwin ''
      for header in WDL/zlib/zutil.h WDL/libpng/pngpriv.h; do
        substituteInPlace "$header" --replace-fail ' || defined(TARGET_OS_MAC)' ""
      done
    '';

    # Upstream ships a customized WDL/LICE tree and no build system.
    # WDL requires signed char even on ARM, where GCC defaults to unsigned.
    buildPhase = ''
      runHook preBuild
      printf '%s\n' WDL/libpng/*.c ${lib.optionalString host.isAarch64 "WDL/libpng/arm/*.c"} WDL/jpeglib/*.c WDL/zlib/*.c kuba/zip.c |
        xargs -P "$NIX_BUILD_CORES" -n1 "$CC" -std=gnu11 -IWDL/zlib -fsigned-char -O2 -fPIC -c

      "$CXX" -std=c++17 -fsigned-char -O2 -fPIC -DSWELL_PROVIDED_BY_APP \
        -IWDL/swell -IWDL/lice -IWDL/jpeglib -IWDL/libpng -IWDL/zlib \
        js_ReaScriptAPI.cpp WDL/lice/{lice_png,lice_png_write,lice_jpg,lice_jpg_write,lice_colorspace,lice}.cpp *.o \
        ${platformFlags} -o ${plugin}
      runHook postBuild
    '';

    installPhase = ''
      runHook preInstall
      install -Dm755 ${plugin} "$out/UserPlugins/${plugin}"
      runHook postInstall
    '';

    passthru.resourcePaths = ["UserPlugins/${plugin}"];
    meta = {
      description = "Additional window, graphics and input APIs for REAPER ReaScripts";
      homepage = "https://github.com/juliansader/js_ReaScriptAPI";
      license = lib.licenses.mit;
      platforms = ["x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin"];
    };
  }
