setup() {
  load '../../src/helper.sh'
}

@test "pass()" {
  run get_env_value 'PYTHONPATH=./src/'
  [ "$status" -eq 0 ]
  [ "$output" == './src/' ]
}

@test "no_equal()" {
  run --separate-stderr get_env_value 'PYTHONPATH./src/'
  [ "$status" -eq 1 ]
  [ "$output" == '' ]
  [ "$stderr" == 'Invalid env line' ]
}

@test "no_key()" {
  run --separate-stderr get_env_value '=./src/'
  [ "$status" -eq 1 ]
  [ "$output" == '' ]
  [ "$stderr" == 'Invalid env line' ]
}

@test "no_value()" {
  run --separate-stderr get_env_value 'PYTHONPATH='
  [ "$status" -eq 1 ]
  [ "$output" == '' ]
  [ "$stderr" == 'Invalid env line' ]
}
