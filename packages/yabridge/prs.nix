{
  fetchurl,
  runCommand,
}: let
  patch = number: head: hash:
    fetchurl {
      name = "yabridge-pr-${toString number}.patch";
      url = "https://github.com/robbert-vdh/yabridge/compare/7529c2d67330f7507649e903ce90782b58153a95...${head}.diff";
      inherit hash;
    };
  # Master already has the editor lifetime changes from #531. Keep only
  # the non-movable Editor declaration from #534 in these two files.
  recovery = patch 534 "faa8e18bff17ad3f024294c7b360d8bb1dd6ac50" "sha256-tA/HGKsz4YTrdjrJEfOzfpHIqhkqp25jaCCzmW5XjTE=";
in {
  "534" = runCommand "yabridge-pr-534-rebased.patch" {} ''
    awk '
      /^diff --git/ { skip = /a\/src\/wine-host\/editor.cpp /; header = /a\/src\/wine-host\/editor.h /; hunks = 0 }
      header && /^@@/ && ++hunks > 1 { skip = 1 }
      !skip
    ' ${recovery} > "$out"
  '';
  # Fix VST3 deadlocks between resizeView() and the host's setup calls
  "548" = patch 548 "c75516ddccbda6bfd60cf894a89432fcf140a644" "sha256-2eAn0feAeiU3o08bqVhGznwq/IfOjGEbmj0jDKjV2/Q=";
  # Keep JUCE popup menus from being managed by the window manager
  "544" = patch 544 "4681bbd5dbfbc233608e83c6074c180fbb8be39e" "sha256-I9kGr+KyjG9Ns7xHkvFub8izZP/MOT8xxUPiVP2wjqE=";
  # wine-host: handle host calls in plugin modal loops
  "538" = patch 538 "c543b8f48edfb6dfda1b849e16f05959630c73b0" "sha256-hKlgjPL5kUE1VL5wkOePFnNMQx3zqEjDLgi4aO8N/PE=";
  # wine-host: repaint the editor after showing or resizing it
  "533" = patch 533 "21db0fbee29959ddf6d8690e9b359bc5ed57e560" "sha256-5orpGEMnwBOAuNa8Fg6HaC9H+LaFAYAUTEwlIiNv6pQ=";
  # wine-host: coalesce mouse moves and dispatch timers first
  "532" = patch 532 "c813330becc38925936d903a05e11c9d7138cf9d" "sha256-JamYPWHWM5AdEdaqgTuolWdu5sc9cE6h0B0Vd3qfinA=";
  # Answer REAPER's per-block gain reduction query locally
  "527" = patch 527 "fbc3688197c6983fbc6d0b4790a5f973399a93a5" "sha256-+lZm7mv7ZWzUM4UcCWIWR665vlVRvNyt3B0N8zPmLvo=";
  # Fix blank plugin GUIs on initial open under KWin compositor
  "526" = patch 526 "e364b368f3a527d2bc72433547732b3c01296d41" "sha256-EOdp9YQJnBr1ymV/AlqCfnNeGonAeBL96nAthp9GAKE=";
  # Make the audio thread's fallback SCHED_FIFO priority configurable
  "509" = patch 509 "dc5b49da48293c204e23087b13baae497a94efa3" "sha256-SJVZwybIilMHYlG7AgD7vT7AP9loUnDwiDM7hLwOyes=";
  # ARA2 Support
  "500" = patch 500 "6b59b7af8e5f183481ccc559148d7a03f9e8673f" "sha256-AwI1vVO7u9usc7xUtX5qfUyfqX/lijnrfHU2KLsyKBc=";
}
