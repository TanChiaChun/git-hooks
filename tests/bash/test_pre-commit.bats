setup() {
  load '../../src/pre-commit'
}

@test "reject_commit_main_branch()" {
  get_git_branch() {
    echo 'main'
  }

  run reject_commit_main_branch
  [ "$status" -eq 1 ]
  [ "$output" == 'Cannot commit to main branch.' ]
}
