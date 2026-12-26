setup() {
  load '../../src/ci.sh'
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
