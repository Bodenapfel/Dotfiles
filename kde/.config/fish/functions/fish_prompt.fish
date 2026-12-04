set -g __fish_git_prompt_showdirtystate 1
set -g __fish_git_prompt_char_stagedstate '+'
set -g __fish_git_prompt_char_dirtystate '*'
set -g __fish_git_prompt_char_stateseparator ''

function fish_prompt
  set -l last_status $status
  set -l suffix '>>'

  if fish_is_root_user
    set suffix '#'
  end

  set_color --bold 5fafff
  printf '%s@%s %s' "$USER" (prompt_hostname) (prompt_pwd --dir-length=0)
  fish_vcs_prompt

  if test $last_status -ne 0
    set_color --bold brred
    printf ' [%s]' "$last_status"
  else
    set_color --bold 5fafff
  end

  printf '\n%s' "$suffix"
  set_color normal
  printf ' '
end
