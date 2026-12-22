_yabridge_run() {
    local candidate current=${COMP_WORDS[COMP_CWORD]}
    COMPREPLY=()
    if (( COMP_CWORD == 1 )); then
        while IFS= read -r candidate; do
            [[ $candidate == "$current"* ]] && COMPREPLY+=("$candidate")
        done < <(yabridge-run --complete-prefixes)
    elif (( COMP_CWORD == 2 )) || [[ ${COMP_WORDS[COMP_CWORD-1]} == --no-sync || ${COMP_WORDS[COMP_CWORD-1]} == --sync ]]; then
        while IFS= read -r candidate; do
            [[ $candidate == "$current"* ]] && COMPREPLY+=("$candidate")
        done < <(yabridge-run --complete-commands; printf '%s\n' --sync --no-sync)
    fi
    return 0
}
complete -o default -F _yabridge_run yabridge-run
