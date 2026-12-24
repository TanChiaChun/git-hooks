setup() {
  load '../../src/ci.sh'
}

@test "current_repo()" {
  declare -g git_hooks_working_dir # To clear shellcheck SC2154

  run set_git_hooks_working_dir
  [ "$status" -eq 0 ]
  [[ "$output" == "Set git-hooks working directory to '"*"/git-hooks'" ]]
  [[ "$git_hooks_working_dir" == *'/git-hooks' ]]
}

@test "submodule_repo()" {
  cd "$BATS_TMPDIR"
  mkdir "$BATS_TMPDIR/git-hooks"
  run set_git_hooks_working_dir
  rm -r './git-hooks'
  cd "$OLDPWD"
  [ "$status" -eq 0 ]
  [[ "$output" == "Set git-hooks working directory to '"*"/git-hooks'" ]]
  [[ "$git_hooks_working_dir" == *'/git-hooks' ]]
}

@test "fail()" {
  cd "$BATS_TMPDIR"
  run --separate-stderr set_git_hooks_working_dir
  cd "$OLDPWD"
  [ "$status" -eq 1 ]
  [ "$output" == '' ]
  [ "$stderr" == 'Unsupported git-hooks working directory' ]
}
