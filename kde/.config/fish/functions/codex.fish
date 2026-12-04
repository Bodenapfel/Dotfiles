function codex
  if set -q TMUX[1]; and test -n "$TMUX"
    command codex $argv
    return $status
  end

  set -l i 1
  while tmux has-session -t "=codex-$i" 2>/dev/null
    set i (math $i + 1)
  end

  tmux new-session -s "codex-$i" env codex $argv
end
