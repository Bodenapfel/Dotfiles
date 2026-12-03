#!/usr/bin/env bash
export LC_ALL=C

# PulseAudio represents 100% as 65536.
target=98304
channel_pattern='[[:alnum:]-]+:[[:space:]]+([0-9]+)[[:space:]]+/'

enforce_volume() {
    local source volume
    source=$(pactl get-default-source) || return
    [[ -n $source && $source != *.monitor ]] || return 0
    volume=$(pactl get-source-volume "$source") || return
    while [[ $volume =~ $channel_pattern ]]; do
        if [[ ${BASH_REMATCH[1]} != "$target" ]]; then
            pactl set-source-volume "$source" "$target"
            return
        fi
        volume=${volume#*"${BASH_REMATCH[0]}"}
    done
}

exec {events}< <(exec pactl subscribe)
enforce_volume

while true; do
    if IFS= read -r -t 15 -u "$events" event; then
        case "$event" in
            "Event "*" on source #"*|"Event "*" on server #"*)
                enforce_volume
                ;;
        esac
    elif (( $? > 128 )); then
        # Also cover changes during subscription startup.
        enforce_volume
    else
        exit 1
    fi
done
