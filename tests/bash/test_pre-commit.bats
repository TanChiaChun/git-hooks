setup() {
  load '../../src/pre-commit'
}

@test "reject_commit_main_branch_git_error()" {
  # shellcheck disable=SC2317,SC2329
  get_git_branch() {
    return 1
  }

  run reject_commit_main_branch
  [ "$status" -eq 1 ]
  [ "$output" == 'Cannot read current Git branch.' ]
}

@test "reject_commit_main_branch_reject_main()" {
  get_git_branch() {
    echo 'main'
  }

  run reject_commit_main_branch
  [ "$status" -eq 1 ]
  [ "$output" == 'Cannot commit to main branch.' ]
}
