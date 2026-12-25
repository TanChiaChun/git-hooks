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
  # shellcheck disable=SC2329
  python() {
    echo 'example.py'
  }

  run has_python_files
  [ "$status" -eq 0 ]
}

@test "has_python_files_no_files()" {
  python() {
    echo ''
  }

  run has_python_files
  [ "$status" -eq 1 ]
}
