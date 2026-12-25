setup() {
  load '../../src/helper.sh'
}

@test "get_first_env_var()" {
  local env_file="$BATS_TMPDIR/.env"
  local env_name='PYTHONPATH'
  local env_line="$env_name=./src/"

  echo "$env_line" >"$env_file"
  echo "$env_name=./tests/" >>"$env_file"

  run get_first_env_var "$env_file" "$env_name"
  rm "$env_file"
  [ "$status" -eq 0 ]
  [ "$output" == "$env_line" ]
}
