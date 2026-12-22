{
  lib,
  runCommand,
  python3,
  bashInteractive,
  coreutils,
  winetricks,
  zenity,
  cli,
  spec,
  wine,
  withWinetricks,
  withDesktop,
}: let
  path = lib.makeBinPath ([wine cli coreutils bashInteractive] ++ lib.optional withWinetricks winetricks ++ lib.optional withDesktop zenity);
in
  runCommand "yabridge-run" {} ''
    mkdir -p "$out/bin" "$out/libexec" "$out/share/"{bash-completion/completions,zsh/site-functions,fish/vendor_completions.d}
    cp ${./runner.py} "$out/libexec/runner.py"
    cp ${./activate.py} "$out/libexec/activate.py"
    cat > "$out/bin/yabridge-run" <<EOF
    #!${bashInteractive}/bin/bash
    export PATH="${path}:\$PATH"
    export WINE="${wine}/bin/wine" WINESERVER="${wine}/bin/wineserver"
    unset WINEPREFIX WINELOADER
    exec ${python3}/bin/python3 -E -s -B "$out/libexec/runner.py" ${spec} "\$@"
    EOF
    chmod +x "$out/bin/yabridge-run"
    cp ${./completion.bash} "$out/share/bash-completion/completions/yabridge-run"
    cp ${./completion.zsh} "$out/share/zsh/site-functions/_yabridge-run"
    cp ${./completion.fish} "$out/share/fish/vendor_completions.d/yabridge-run.fish"
    ${lib.optionalString withDesktop ''
      mkdir -p "$out/share/applications"
      cat > "$out/share/applications/yabridge-run.desktop" <<EOF
      [Desktop Entry]
      Type=Application
      Name=Run Windows Installer with yabridge
      Exec=$out/bin/yabridge-run --desktop %f
      Icon=wine
      Categories=AudioVideo;Audio;
      MimeType=application/x-bat;application/x-ms-dos-executable;application/x-msi;application/vnd.microsoft.portable-executable;
      EOF
    ''}
  ''
