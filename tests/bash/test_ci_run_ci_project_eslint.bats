setup() {
  load '../../src/ci.sh'

  tmp_dir="$BATS_TEST_DIRNAME/tmpdir"
  mkdir "$tmp_dir"
  echo '' >"$tmp_dir/.gitignore"
  cp "$BATS_TEST_DIRNAME/../../config/eslint.base.mts" "$tmp_dir/"
  cp "$BATS_TEST_DIRNAME/sample_vue/eslint.config.sample" \
    "$tmp_dir/eslint.config.mts"
  cd "$tmp_dir" || return 1
}

teardown() {
  cd "$OLDPWD" && rm -r "$tmp_dir"
}

@test "pass()" {
  cp "$BATS_TEST_DIRNAME/sample_vue/eslint_pass.sample" 'main.ts'
  run run_ci_project 'eslint'
  [ "$status" -eq 0 ]
}

@test "fail_implicit_return()" {
  cp "$BATS_TEST_DIRNAME/sample_vue/eslint_fail_implicit_return.sample" \
    'main.ts'
  run run_ci_project 'eslint'
  [ "$status" -ne 0 ]
}

@test "fail_import_sort()" {
  cp "$BATS_TEST_DIRNAME/sample_vue/eslint_fail_import_sort.sample" 'main.ts'
  run run_ci_project 'eslint'
  [ "$status" -ne 0 ]
}

@test "fail_module_sort()" {
  cp "$BATS_TEST_DIRNAME/sample_vue/eslint_fail_module_sort.sample" 'main.ts'
  run run_ci_project 'eslint'
  [ "$status" -ne 0 ]
}
