fish_add_path ~/bin ~/.local/bin /snap/bin ~/.cargo/bin

set -gx EDITOR /snap/bin/nvim
set -gx VISUAL /snap/bin/nvim

if status is-interactive
  # Commands to run in interactive sessions can go here

  fish_vi_key_bindings

  # ──────────────────────────────────────────────
  # Aliases
  # ──────────────────────────────────────────────
  alias motd='run-parts /etc/update-motd.d/'
  alias fixperms='sudo chown -R 1000:1000 /srv/media/shows /srv/media/incoming'
  alias sysupdate='sudo apt update && sudo apt upgrade -y && sudo apt autoremove -y && sudo apt autoclean -y'
  alias update='sudo apt update && sudo apt upgrade -y'
  alias cl='clear'
  alias ampperms='sudo chown -R amp:amp /home/amp/.ampdata/'
  alias code-server-update='curl -fsSL https://code-server.dev/install.sh | sh'
  alias code='/snap/code/current/usr/share/code/bin/code'


  # ──────────────────────────────────────────────
  # Abbr
  # ──────────────────────────────────────────────

  # Expand !! to the previous command, including after sudo.
  function __expand_last_history_item
    set -q history[1]; or return 1
    printf '%s\n' "$history[1]"
  end
  abbr -a '!!' --position anywhere --function __expand_last_history_item

  # tmux
  abbr -a tl 'tmux list-sessions'
  abbr -a ts 'tmux new-session -s'
  abbr -a ta 'tmux attach -t'
  abbr -a tkss 'tmux kill-session -t'
  abbr -a tksv 'tmux kill-server'

  # git
  abbr -a gcam 'git commit --all --message'
  abbr -a gst 'git status'
  abbr -a gp 'git push'
  abbr -a ga 'git add'
  abbr -a gf 'git fetch'

end
