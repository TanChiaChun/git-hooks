setup() {
  load '../../src/ci.sh'

  unset -v git_hooks_working_dir
}

@test "current_shell()" {
  declare -g git_hooks_working_dir # To clear shellcheck SC2154

  set_git_hooks_working_dir
  [[ "$git_hooks_working_dir" == *'/git-hooks' ]]
}

@test "current_repo()" {
  run set_git_hooks_working_dir
  [ "$status" -eq 0 ]
  [[ "$output" == "Set git-hooks working directory to '"*"/git-hooks'" ]]
}

@test "submodule_repo()" {
  cd "$BATS_TMPDIR"
  mkdir "$BATS_TMPDIR/git-hooks"
  run set_git_hooks_working_dir
  rm -r './git-hooks'
  cd "$OLDPWD"
  [ "$status" -eq 0 ]
  [[ "$output" == "Set git-hooks working directory to '"*"/git-hooks'" ]]
}

@test "fail()" {
  cd "$BATS_TMPDIR"
  run --separate-stderr set_git_hooks_working_dir
  cd "$OLDPWD"
  [ "$status" -eq 1 ]
  [ "$output" == '' ]
  [ "$stderr" == 'Unsupported git-hooks working directory' ]
}
