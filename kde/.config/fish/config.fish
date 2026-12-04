fish_add_path --path "$HOME/.opencode/bin" "$HOME/.local/bin"

# ──────────────────────────────────────────────
# Environment Variables
# ──────────────────────────────────────────────
set -gx EDITOR nvim
set -gx VISUAL nvim

if status is-interactive
  # Commands to run in interactive sessions can go here

  fish_vi_key_bindings

  # ──────────────────────────────────────────────
  # Aliases
  # ──────────────────────────────────────────────
  alias ll="ls -l"
  # alias update='sudo zypper refresh && sudo zypper dup && flatpak update --user -y && sudo flatpak update --system -y'
  alias update='sudo dnf upgrade --refresh && flatpak update --user -y && sudo flatpak update --system -y'
  alias hypr="start-hyprland"
  alias clfetch="clear && fastfetch"

  alias server="ssh dk@192.168.105.118"

  alias ubumount='sshfs root@192.168.105.118:/ ~/remote/root@ubuntu'
  alias dkmount='sshfs dk@192.168.105.118:/home/dk/ ~/remote/dk@ubuntu'
  alias media='sshfs dk@192.168.105.118:/data/ ~/remote/media'

  # only for nixos, unsafe for fedora
  # alias cpfonts='sudo rm -rf "$HOME/.local/share/fonts"; mkdir -p "$HOME/.local/share/fonts" && cp -L /run/current-system/sw/share/X11/fonts/* "$HOME/.local/share/fonts/"'
  alias tailget='tailscale file get ~/Downloads'
  alias python='python3'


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
  abbr -a ts 'tmux new-session'
  abbr -a ta 'tmux attach'
  abbr -a tkss 'tmux kill-session'
  abbr -a tksv 'tmux kill-server'

  # git
  abbr -a gcam 'git commit --all --message'
  abbr -a gc 'git commit'
  abbr -a gst 'git status'
  abbr -a gp 'git push'
  abbr -a ga 'git add'
  abbr -a gf 'git fetch'

end
