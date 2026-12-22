complete -c yabridge-run -n '__fish_is_first_arg' -f -a '(yabridge-run --complete-prefixes)'
complete -c yabridge-run -n 'test (count (commandline -opc)) -eq 2; or __fish_prev_arg_in --sync --no-sync' -a '(yabridge-run --complete-commands)'
complete -c yabridge-run -n 'test (count (commandline -opc)) -eq 2' -l sync -d 'Sync after success'
complete -c yabridge-run -n 'test (count (commandline -opc)) -eq 2' -l no-sync -d 'Skip automatic sync'
