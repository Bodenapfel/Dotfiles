set -g __fish_git_prompt_showdirtystate 1
set -g __fish_git_prompt_char_stagedstate '+'
set -g __fish_git_prompt_char_dirtystate '*'
set -g __fish_git_prompt_char_stateseparator ''
set -g __fish_git_prompt_showupstream informative
set -g __fish_git_prompt_char_upstream_ahead '↑'
set -g __fish_git_prompt_char_upstream_behind '↓'

function fish_prompt
  set -l last_status $status
  # Ubuntu orange matches xterm color 166 from the old Zsh prompt.
  # Use yellow on the Linux TTY, which has no orange in its basic palette.
  set -l prompt_color d75f00
  set -l error_color brred
  set -l suffix '>>'

  if test "$TERM" = linux
    set prompt_color yellow
    set error_color red
  end

  if fish_is_root_user
    set suffix '#'
  end

  set_color --bold $prompt_color
  printf '%s@%s %s' "$USER" (prompt_hostname) (prompt_pwd --dir-length=0)
  fish_vcs_prompt

  if test $last_status -ne 0
    set_color --bold $error_color
    printf ' [%s]' "$last_status"
  else
    set_color --bold $prompt_color
  end

  printf '\n%s' "$suffix"
  set_color normal
  printf ' '
end
