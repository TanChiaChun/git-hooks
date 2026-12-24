setup() {
  load '../../src/ci.sh'

  export tmp_dir="$BATS_TMPDIR/tmpdir"
  mkdir "$tmp_dir"
  cd "$tmp_dir" || exit 1
}

teardown() {
  cd "$OLDPWD" || exit 1
  rm -r "$tmp_dir"
}

@test "bats_empty()" {
  mapfile -t expected_output <<EOF
##################################################
Running bats
##################################################
bats tests directory not found
EOF
  run run_ci_dir 'bats'
  [ "$status" -eq 0 ]
  local OLD_IFS="$IFS"
  IFS=$'\n'
  [ "$output" == "${expected_output[*]}" ]
  IFS="$OLD_IFS"
}

@test "bats_pass()" {
  mkdir 'tests'
  mkdir 'tests/bash'
  cp "$BATS_TEST_DIRNAME/sample_bash/bats_pass.sample" \
    './tests/bash/test_ci.bats'
  run run_ci_dir 'bats'
  rm -r './tests'
  [ "$status" -eq 0 ]
}

@test "bats_fail()" {
  mkdir 'tests'
  mkdir 'tests/bash'
  cp "$BATS_TEST_DIRNAME/sample_bash/bats_fail.sample" \
    './tests/bash/test_ci.bats'
  run run_ci_dir 'bats'
  rm -r './tests'
  [ "$status" -ne 0 ]
}
