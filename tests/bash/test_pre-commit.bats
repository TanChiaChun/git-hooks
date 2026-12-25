setup() {
  load '../../src/pre-commit'
}

@test "reject_commit_main_branch_git_error()" {
  # shellcheck disable=SC2329
  get_git_branch() {
    return 1
  }

  run --separate-stderr reject_commit_main_branch
  [ "$status" -eq 1 ]
  [ "$output" == '' ]
  [ "$stderr" == 'Cannot read current Git branch.' ]
}

@test "reject_commit_main_branch_reject_main()" {
  # shellcheck disable=SC2329
  get_git_branch() {
    echo 'main'
  }

  run --separate-stderr reject_commit_main_branch
  [ "$status" -eq 1 ]
  [ "$output" == '' ]
  [ "$stderr" == 'Cannot commit to main branch.' ]
}

@test "reject_commit_main_branch_allow_non_main()" {
  get_git_branch() {
    echo 'feature/example'
  }

  run reject_commit_main_branch
  [ "$status" -eq 0 ]
}
