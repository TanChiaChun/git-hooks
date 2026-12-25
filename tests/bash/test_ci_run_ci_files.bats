setup() {
  load '../../src/ci.sh'

  export test_file="$BATS_TMPDIR/test"
  # shellcheck disable=SC2329
  python() {
    echo "$test_file"
  }
}

teardown() {
  if [[ -f "$test_file" ]]; then
    rm "$test_file"
  fi
}

@test "shfmt_pass()" {
  cp "$BATS_TEST_DIRNAME/sample_bash/shfmt_pass.sample" "$test_file"
  run run_ci_files 'shfmt'
  [ "$status" -eq 0 ]
}

@test "shfmt_fail()" {
  cp "$BATS_TEST_DIRNAME/sample_bash/shfmt_fail.sample" "$test_file"
  run run_ci_files 'shfmt'
  [ "$status" -ne 0 ]
}

@test "shellcheck_pass()" {
  cp "$BATS_TEST_DIRNAME/sample_bash/shellcheck_pass.sample" "$test_file"
  run run_ci_files 'shellcheck'
  [ "$status" -eq 0 ]
}

@test "shellcheck_fail()" {
  cp "$BATS_TEST_DIRNAME/sample_bash/shellcheck_fail.sample" "$test_file"
  run run_ci_files 'shellcheck'
  [ "$status" -ne 0 ]
}

@test "black_pass()" {
  cp "$BATS_TEST_DIRNAME/sample_python/black_pass.sample" "$test_file"
  run run_ci_files 'black'
  [ "$status" -eq 0 ]
}

@test "black_fail()" {
  cp "$BATS_TEST_DIRNAME/sample_python/black_fail.sample" "$test_file"
  run run_ci_files 'black'
  [ "$status" -ne 0 ]
}

@test "pylint_pass()" {
  cp "$BATS_TEST_DIRNAME/sample_python/pylint_pass.sample" "$test_file"
  run run_ci_files 'pylint'
  [ "$status" -eq 0 ]
}

@test "pylint_fail()" {
  cp "$BATS_TEST_DIRNAME/sample_python/pylint_fail.sample" "$test_file"
  run run_ci_files 'pylint'
  [ "$status" -ne 0 ]
}

@test "mypy_pass()" {
  cp "$BATS_TEST_DIRNAME/sample_python/mypy_pass.sample" "$test_file"
  run run_ci_files 'mypy'
  [ "$status" -eq 0 ]
}

@test "mypy_fail()" {
  cp "$BATS_TEST_DIRNAME/sample_python/mypy_fail.sample" "$test_file"
  run run_ci_files 'mypy'
  [ "$status" -ne 0 ]
}

@test "isort_pass()" {
  cp "$BATS_TEST_DIRNAME/sample_python/isort_pass.sample" "$test_file"
  run run_ci_files 'isort'
  [ "$status" -eq 0 ]
}

@test "isort_fail()" {
  cp "$BATS_TEST_DIRNAME/sample_python/isort_fail.sample" "$test_file"
  run run_ci_files 'isort'
  [ "$status" -ne 0 ]
}

@test "isort_invalid_pythonpath()" {
  get_pythonpath_value() {
    return 1
  }

  run run_ci_files 'isort'
  [ "$status" -ne 0 ]
}

@test "no_files()" {
  # shellcheck disable=SC2329
  python() {
    echo ''
  }

  run run_ci_files 'shellcheck'
  [ "$status" -eq 0 ]
  [ "$output" == 'shellcheck no files' ]
}

@test "git_files_filter_fail()" {
  python() {
    return 1
  }

  run --separate-stderr run_ci_files 'black'
  [ "$status" -eq 1 ]
  [ "$output" == '' ]
  [ "$stderr" == 'black failed to get Git files' ]
}

@test "invalid_choice()" {
  run --separate-stderr run_ci_files 'invalid'
  [ "$status" -eq 1 ]
  [ "$output" == '' ]
  [ "$stderr" == 'Invalid CI choice' ]
}
