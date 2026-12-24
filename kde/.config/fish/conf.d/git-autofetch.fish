# Run the checks and fetch in a detached Fish process, off the prompt path.
if not status is-interactive
    test "$argv[1]" = --fetch; or return
    set -l dir (command git rev-parse --git-dir 2>/dev/null); or return
    test -w "$dir"; and not test -e "$dir/NO_AUTO_FETCH"; or return
    set -l log "$dir/FETCH_LOG"
    set -l interval "$argv[2]"
    string match -qr '^[0-9]+$' -- "$interval"; or set interval 60

    # BSD stat on macOS, GNU stat on Linux.
    if test -e "$log"
        test -f "$log"; and test -w "$log"; or return
        set -l last
        if test (uname) = Darwin
            set last (stat -f %m "$log")
        else
            set last (stat -c %Y "$log")
        end
        test (math (date +%s) - "$last") -ge "$interval"; or return
    end

    # Claim the fetch before contacting remotes, including on failed attempts.
    command mkdir "$dir/FETCH_LOG.lock" 2>/dev/null; or return
    if date -R >"$log"
        set -lx GIT_SSH_COMMAND 'ssh -o BatchMode=yes'
        set -lx GIT_TERMINAL_PROMPT 0
        command git fetch --all --recurse-submodules=yes >>"$log" 2>&1
    end
    command rmdir "$dir/FETCH_LOG.lock"
    return
end

function __dotfiles_git_autofetch --on-event fish_prompt
    command fish --no-config (status filename) --fetch "$GIT_AUTO_FETCH_INTERVAL" </dev/null >/dev/null 2>&1 &
    disown $last_pid 2>/dev/null
end

function git-auto-fetch --description 'Toggle automatic fetching for this repository'
    set -l dir (command git rev-parse --git-dir); or return 1
    set -l guard "$dir/NO_AUTO_FETCH"
    if test -e "$guard"
        command rm -- "$guard"; and echo enabled
    else
        command touch "$guard"; and echo disabled
    end
end
