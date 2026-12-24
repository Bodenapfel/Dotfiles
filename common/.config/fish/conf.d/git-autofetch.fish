# Keep repository discovery and all filesystem checks off the prompt path.
if not status is-interactive
    test "$argv[1]" = --fetch; or return
    set -l dir (command git rev-parse --absolute-git-dir 2>/dev/null); or return
    test -w "$dir"; and not test -e "$dir/NO_AUTO_FETCH"; or return
    set -l log "$dir/FETCH_LOG"
    set -l interval "$argv[2]"
    string match -qr '^[0-9]+$' -- "$interval"; or set interval 180

    function __dotfiles_fetch_due -a log interval
        not test -L "$log"; or return 1
        test -e "$log"; or return 0
        test -f "$log"; and test -w "$log"; or return 1
        set -l age (path mtime -R "$log"); or return 1
        test "$age" -ge "$interval"
    end
    __dotfiles_fetch_due "$log" "$interval"; or return

    # Only remove the specific dead owner's marker. A new owner has a
    # different PID, and rmdir cannot remove a populated lock.
    set -l lock "$log.lock"
    if test -d "$lock"
        not test -L "$lock"; or return
        set -l owners "$lock"/*
        if set -q owners[1]
            set -l pid (path basename "$owners[1]")
            string match -qr '^[1-9][0-9]*$' -- "$pid"; or return
            command kill -0 "$pid" 2>/dev/null; and return
            command rmdir "$lock/$pid" 2>/dev/null; or return
        else
            # Allow time to create the marker, and recover old empty locks.
            set -l age (path mtime -R "$lock"); or return
            test "$age" -ge 60; or return
        end
        command rmdir "$lock" 2>/dev/null; or return
    end
    command mkdir "$lock" 2>/dev/null; or return
    command mkdir "$lock/$fish_pid" 2>/dev/null; or return
    function __dotfiles_fetch_cleanup --on-event fish_exit --inherit-variable lock
        command rmdir "$lock/$fish_pid" "$lock" 2>/dev/null
    end

    # If two workers replaced an empty lock, let just one wait for cleanup.
    set -l markers "$lock"/*
    if set -q markers[2]
        test "$markers[1]" = "$lock/$fish_pid"; or return
        command sleep 0.1
        set markers "$lock"/*
        test (count $markers) -eq 1; or return
    end

    # Another shell may have finished between the first check and mkdir.
    __dotfiles_fetch_due "$log" "$interval"; or return
    not test -e "$dir/NO_AUTO_FETCH"; or return
    command date '+%Y-%m-%d %H:%M:%S %z' >"$log"; or return
    set -lx GIT_TERMINAL_PROMPT 0
    if not set -q GIT_SSH_COMMAND; and not set -q GIT_SSH
        command git config --get core.sshCommand >/dev/null
        if test $status -eq 1
            # This Fish process is dedicated to this one fetch.
            set -gx GIT_SSH_COMMAND 'ssh -o BatchMode=yes -o ConnectTimeout=10'
        end
    end
    command git fetch --all --recurse-submodules=on-demand --no-write-fetch-head >>"$log" 2>&1
    return
end

function __dotfiles_git_autofetch --on-event fish_prompt
    command fish --no-config (status filename) --fetch "$GIT_AUTO_FETCH_INTERVAL" </dev/null >/dev/null 2>&1 &
    disown $last_pid 2>/dev/null
end

function git-auto-fetch --description 'Toggle automatic fetching for this repository'
    set -l dir (command git rev-parse --absolute-git-dir); or return 1
    set -l guard "$dir/NO_AUTO_FETCH"
    if test -e "$guard"
        command rm -- "$guard"; and echo enabled
    else
        command touch "$guard"; and echo disabled
    end
end
