setup() {
  load '../../src/ci.sh'
}

@test "handle_ci_fail()" {
  mapfile -t expected_output <<EOF
$(echo_red_text '##################################################')
$(echo_red_text 'unittest fail')
$(echo_red_text '##################################################')
EOF
  run handle_ci_fail 'unittest'
  [ "$status" -eq 1 ]
  local OLD_IFS="$IFS"
  IFS=$'\n'
  [ "$output" == "${expected_output[*]}" ]
  IFS="$OLD_IFS"
}

@test "has_python_files()" {
  run has_python_files
  [ "$status" -eq 0 ]

  # Cannot test fail test case for now as git_files_filter.py has been set to
  # always output 1 file when run from Bats.
}

@test "source_sh_script_dir()" {
  run source_sh_script_dir 'helper.sh'
  [ "$status" -eq 0 ]
}

@test "source_sh_script_dir_not_found()" {
  run --separate-stderr source_sh_script_dir 'invalid.sh'
  [ "$status" -eq 1 ]
  [ "$output" == '' ]
  [[ "$stderr" == *" not found" ]]
}
