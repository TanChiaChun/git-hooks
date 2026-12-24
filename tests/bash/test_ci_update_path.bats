setup() {
  load '../../src/ci.sh'
}

@test "pass1()" {
  run update_path 'path'
  [ "$status" -eq 0 ]
  [[ "$output" == *'/path' ]]
}

@test "pass2()" {
  cd "$BATS_TMPDIR"
  echo '' >'./test.ini'
  run update_path 'test.ini'
  rm './test.ini'
  cd "$OLDPWD"
  [ "$status" -eq 0 ]
  [ "$output" == './test.ini' ]
}

@test "fail_dot()" {
  run --separate-stderr update_path './path'
  [ "$status" -eq 1 ]
  [ "$output" == '' ]
  [ "$stderr" == 'Path should not start with . or /' ]
}

@test "fail_slash()" {
  run --separate-stderr update_path '/path'
  [ "$status" -eq 1 ]
  [ "$output" == '' ]
  [ "$stderr" == 'Path should not start with . or /' ]
}
