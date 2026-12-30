setup() {
  load '../../src/ci.sh'

  tmp_dir="$BATS_TEST_DIRNAME/tmpdir"
  mkdir "$tmp_dir"
  cd "$tmp_dir" || return 1
}

teardown() {
  cd "$OLDPWD" && rm -r "$tmp_dir"
}

@test "black_pass()" {
  cp "$BATS_TEST_DIRNAME/sample_python/black_pass.sample" 'test.py'
  run run_ci_project 'black'
  [ "$status" -eq 0 ]
}

@test "black_fail()" {
  cp "$BATS_TEST_DIRNAME/sample_python/black_fail.sample" 'test.py'
  run run_ci_project 'black'
  [ "$status" -ne 0 ]
}

@test "invalid_choice()" {
  mapfile -t expected_output <<EOF
##################################################
Running invalid
##################################################
EOF
  run --separate-stderr run_ci_project 'invalid'
  [ "$status" -eq 1 ]
  [ "$output" == "$(printf '%s\n' "${expected_output[@]}")" ]
  [ "$stderr" == 'Invalid CI choice' ]
}
