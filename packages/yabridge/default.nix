{
  pkgs,
  source,
  wine ? pkgs.wineWow64Packages.staging,
  stableWine ? pkgs.wineWow64Packages.yabridge,
  extraPatches ? [],
  pullRequests ? [],
}: let
  inherit (pkgs) lib;
  version = "5.1.1-unstable-${source.shortRev}";
  wineWow64Packages = pkgs.wineWow64Packages // {yabridge = wine;};
  prs = pkgs.callPackage ./prs.nix {};
  ara = pkgs.fetchFromGitHub {
    owner = "Celemony";
    repo = "ARA_API";
    rev = "65ec5c43b943a48cb5446f448a0492db6af8534b";
    hash = "sha256-oyKfVUMHB4GVqbZi8YblhgQfrfmVKQJ4LeffON793ns=";
  };
  # Reuse nixpkgs' SDKs, profile lookup and Wine loader patches.
  base = pkgs.yabridge.override {
    inherit wineWow64Packages;
    fetchFromGitHub = args:
      pkgs.fetchFromGitHub (args
        // lib.optionalAttrs (args.repo == "asio") {
          tag = "asio-1-34-2";
          hash = "sha256-B9tFXcmBn7n4wEdnfjw5o90fC/cG5+WMdu/K4T6Y+jI=";
        });
  };
  mkBridge = defaults: let
    selected = lib.unique (defaults ++ pullRequests);
    withAra = builtins.elem 500 selected;
  in
    base.overrideAttrs (old: {
      inherit version;
      src = source;
      # Master already guards the 32-bit dependencies with -Dbitbridge=false.
      patches = builtins.filter (p: baseNameOf (toString p) != "libyabridge-drop-32-bit-support.patch") old.patches ++ map (n: prs.${toString n}) selected ++ extraPatches;
      mesonFlags = old.mesonFlags ++ lib.optional withAra "-Dara=true";
      postPatch =
        old.postPatch
        + lib.optionalString (builtins.elem 534 selected) ''
          # PR 534 calls through the proxy, which was only forward-declared.
          sed -i '/#include "plug-view-proxy.h"/a #include "plugin-proxy.h"' src/plugin/bridges/vst3-impls/plug-view-proxy.cpp
        ''
        + lib.optionalString withAra ''
          cp -R --no-preserve=mode,ownership ${ara} subprojects/ara
          cp subprojects/packagefiles/ara/meson.build subprojects/ara/
        '';
    });
  bridge = mkBridge [];
  # The optional patches affect the C++ bridge only.
  ctl =
    (pkgs.yabridgectl.override {
      inherit wineWow64Packages;
      yabridge = bridge;
    }).overrideAttrs (_: {
      sourceRoot = "source";
      patchFlags = ["-p1"];
      cargoDeps = pkgs.rustPlatform.fetchCargoVendor {
        src = source;
        inherit version;
        pname = "yabridgectl";
        hash = "sha256-WQ90IAyoUEDRf/N3XQPSSwZ/Lrtne1Tk6otFPKpA7Ik=";
      };
    });
in {
  yabridge-git = bridge;
  yabridgectl-git = ctl;
  yabridge-experimental = mkBridge [527 526 548];
  yabridgectl-experimental = ctl;
  yabridge-ara = mkBridge [500];
  yabridgectl-ara = ctl;
  yabridge = pkgs.yabridge.override {wineWow64Packages = pkgs.wineWow64Packages // {yabridge = stableWine;};};
  yabridgectl = pkgs.yabridgectl.override {wineWow64Packages = pkgs.wineWow64Packages // {yabridge = stableWine;};};
}
