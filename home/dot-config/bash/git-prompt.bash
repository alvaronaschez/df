__prompt_git() {
  # falls back to the commit hash on a detached HEAD
  local branch=$(git symbolic-ref --short -q HEAD 2>/dev/null || git rev-parse --short HEAD 2>/dev/null)
  [[ $branch ]] || return
  [[ $(git status --porcelain 2>/dev/null) ]] && branch+='*'

  local behind ahead
  read -r behind ahead < <(git rev-list --left-right --count '@{upstream}...HEAD' 2>/dev/null)
  (( behind > 0 )) && branch+=" ⇣$behind"
  (( ahead > 0 )) && branch+=" ⇡$ahead"

  local stashes=$(git rev-list --walk-reflogs --count refs/stash 2>/dev/null)
  (( stashes > 0 )) && branch+=" \$$stashes"

  local dir=$(git rev-parse --git-dir 2>/dev/null)
  if [[ -d $dir/rebase-merge || -d $dir/rebase-apply ]]; then
    branch+='|rebase'
  elif [[ -f $dir/MERGE_HEAD ]]; then
    branch+='|merge'
  elif [[ -f $dir/CHERRY_PICK_HEAD ]]; then
    branch+='|cherry-pick'
  elif [[ -f $dir/REVERT_HEAD ]]; then
    branch+='|revert'
  elif [[ -f $dir/BISECT_LOG ]]; then
    branch+='|bisect'
  fi

  echo " ($branch)"
}
