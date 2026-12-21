{
  lib,
  stdenv,
  fetchzip,
  fetchFromGitHub,
  meson,
  ninja,
  pkg-config,
  php,
  boost,
  freetype,
  fmt,
  libjpeg,
  libpng,
  md4c,
  zlib,
  fontconfig,
  gtk3,
  libepoxy,
  libxkbcommon,
  waylandSource ? null,
}: let
  wayland = waylandSource != null;
  release = "0.10.0.5";
  version =
    if wayland
    then "${release}-wayland-${waylandSource.shortRev}"
    else release;
  base = "https://codeberg.org/cfillion/reaimgui";
  # The release and PR #39 use the same gitlinks. Fetch separately for an offline Meson build.
  submodules = {
    WDL = fetchFromGitHub {
      owner = "justinfrankel";
      repo = "WDL";
      rev = "c4ceca240a5b503161f2fbaee7c25f36d418ea86";
      hash = "sha256-Z0eJnONFF83mPgGcCpAPX6TJ6SHnzFRoBL0Lj+uIgjA=";
    };
    imgui = fetchFromGitHub {
      owner = "cfillion";
      repo = "imgui";
      rev = "a2de0c500e67c569f2ac5f4cf02fb5dd04b5bf9e";
      hash = "sha256-hBsB2Og7ol2k7eiPKFFYvpLcp9RLUmupiwCW90ucfko=";
    };
    reaper-sdk = fetchFromGitHub {
      owner = "justinfrankel";
      repo = "reaper-sdk";
      rev = "9d3bbea7a2d58c4ab0b9f6598041ebb515fa4e08";
      hash = "sha256-nO5u5VC5TEd4hbXYAwxEpYv0mETpQ+ayOeJqOzSwLnk=";
    };
  };
  host = stdenv.hostPlatform;
  arch =
    if host.isDarwin && host.isAarch64
    then "arm64"
    else host.parsed.cpu.name;
  plugin = "reaper_imgui-${arch}${host.extensions.sharedLibrary}";
  scripts = "Scripts/ReaTeam Extensions/API";
in
  stdenv.mkDerivation {
    pname = "reaper-reaimgui";
    inherit version;
    src =
      if wayland
      then waylandSource
      else
        fetchzip {
          url = "${base}/archive/v${version}.tar.gz";
          hash = "sha256-9OyX5If/Kph+EJVrVPVhkCib8WF3/2wJyMjDfGyn6kc=";
        };

    # Compile the embedded shader when Metal initializes. The Nix SDK does
    # not ship Xcode's offline metal and metallib tools.
    patches =
      lib.optional host.isDarwin ./reaimgui-metal.patch
      ++ lib.optional wayland ./reaimgui-wayland-shutdown.patch;

    nativeBuildInputs = [meson ninja pkg-config php];
    buildInputs =
      [boost freetype libjpeg libpng md4c zlib]
      # Upstream falls back to fmt when libc++ lacks std::format.
      ++ lib.optional host.isDarwin fmt
      ++ lib.optionals host.isLinux [fontconfig gtk3 libepoxy]
      ++ lib.optional wayland libxkbcommon;

    postPatch = ''
      ${lib.concatStringsSep "\n" (lib.mapAttrsToList (name: src: ''
          mkdir -p subprojects/${name}/${name}
          cp -R ${src}/. subprojects/${name}/${name}/
        '')
        submodules)}
      # Supply the version to Meson without a Git checkout.
      substituteInPlace tools/meson.build \
        --replace-fail "find_program('git'), 'describe', '--match=v*', '--dirty=+'" "'echo', 'v${version}'"
      substituteInPlace meson.build \
        --replace-fail 'arch_suffix = host_machine.cpu()' "arch_suffix = '${arch}'"
    '';

    mesonFlags = [
      "-Dtests=disabled"
      "-Db_lto=false"
      "-Dwerror=false"
      "-Dbindings=human,python"
      "-Dresource_path=${placeholder "out"}"
    ];

    # Generate the Lua compatibility layer without building example plugins.
    postInstall = ''
      install -Dm644 ../examples/demo.lua "$out/${scripts}/ReaImGui_Demo.lua"
      php -d short_open_tag=on ../examples/gfx2imgui.lua > "$out/${scripts}/gfx2imgui.lua"
    '';

    passthru.resourcePaths = [
      "UserPlugins/${plugin}"
      "Data/reaper_imgui_doc.html"
      "${scripts}/imgui.lua"
      "${scripts}/imgui.py"
      "${scripts}/gfx2imgui.lua"
      "${scripts}/ReaImGui_Demo.lua"
    ];

    meta = {
      description = "Dear ImGui bindings for REAPER ReaScripts";
      homepage = base;
      license = lib.licenses.lgpl3Plus;
      platforms = ["x86_64-linux" "aarch64-linux"] ++ lib.optionals (!wayland) ["x86_64-darwin" "aarch64-darwin"];
    };
  }
