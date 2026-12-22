#compdef yabridge-run
local -a choices
if (( CURRENT == 2 )); then
    choices=("${(@f)$(yabridge-run --complete-prefixes)}")
    _describe 'Wine prefix' choices
elif (( CURRENT == 3 )) || [[ $words[CURRENT-1] == (--sync|--no-sync) ]]; then
    choices=("${(@f)$(yabridge-run --complete-commands)}" --sync --no-sync)
    _alternative 'commands:command:compadd -a choices' 'files:installer:_files'
else
    _files
fi
