setup() {
  load '../../src/helper.sh'

  env_file="$BATS_TMPDIR/.env"
  env_name='PYTHONPATH'
}

teardown() {
  rm -f "$env_file"
}

@test "get_first_env_var()" {
  local env_line="$env_name=./src/"

  echo "$env_line" >"$env_file"
  echo "$env_name=./tests/" >>"$env_file"

  run get_first_env_var "$env_file" "$env_name"
  [ "$status" -eq 0 ]
  [ "$output" == "$env_line" ]
}

@test "get_first_env_var_match_start()" {
  local env_line="$env_name=./tests/"

  echo "# $env_name=./src/" >"$env_file"
  echo "$env_line" >>"$env_file"

  run get_first_env_var "$env_file" "$env_name"
  [ "$status" -eq 0 ]
  [ "$output" == "$env_line" ]
}
