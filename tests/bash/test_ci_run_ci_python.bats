setup() {
  load '../../src/ci.sh'

  cd "$BATS_TMPDIR" || exit 1
}

teardown() {
  cd "$OLDPWD" || exit 1
}

@test "missing_venv()" {
  # shellcheck disable=SC2329
  has_python_files() {
    return 0
  }

  run --separate-stderr run_ci_python
  [ "$status" -eq 1 ]
  [ "$output" == '' ]
  [ "$stderr" == 'python files found, but venv not created' ]
}

@test "no_python_files()" {
  has_python_files() {
    return 1
  }

  run run_ci_python
  [ "$status" -eq 0 ]
  [ "$output" == 'python no files' ]
}
