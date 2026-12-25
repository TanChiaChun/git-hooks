setup() {
  load '../../src/ci.sh'

  cd "$BATS_TMPDIR" || exit 1
}

teardown() {
  cd "$OLDPWD" || exit 1
}

@test "missing_tsconfig()" {
  run run_ci_vue
  [ "$status" -eq 0 ]
  [ "$output" == 'no tsconfig.json' ]
}

@test "missing_node_modules()" {
  echo '' >'./tsconfig.json'
  run --separate-stderr run_ci_vue
  rm './tsconfig.json'
  [ "$status" -eq 1 ]
  [ "$output" == '' ]
  [ "$stderr" == 'tsconfig.json found, but node_modules is missing' ]
}
