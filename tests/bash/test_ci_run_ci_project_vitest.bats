setup() {
  load '../../src/ci.sh'

  tmp_dir="$BATS_TEST_DIRNAME/tmpdir"
  mkdir "$tmp_dir"
  cd "$tmp_dir" || exit 1
}

teardown() {
  cd "$OLDPWD" || exit 1
  rm -r "$tmp_dir"
}

@test "ts_pass()" {
  cp "$BATS_TEST_DIRNAME/sample_vue/vitest_ts_test_pass.sample" 'main.test.ts'
  run run_ci_project 'vitest'
  [ "$status" -eq 0 ]
}

@test "ts_fail()" {
  cp "$BATS_TEST_DIRNAME/sample_vue/vitest_ts_test_fail.sample" 'main.test.ts'
  run run_ci_project 'vitest'
  [ "$status" -ne 0 ]
}

@test "ts_pass_coverage()" {
  cp "$BATS_TEST_DIRNAME/sample_vue/vitest_ts_test_pass.sample" 'main.test.ts'
  run run_ci_project 'vitest_coverage'
  local is_exist_index_html='false'
  if [[ -f './coverage/index.html' ]]; then
    is_exist_index_html='true'
  fi
  [ "$status" -eq 0 ]
  [ "$is_exist_index_html" == 'true' ]
}

@test "vue_pass()" {
  cp "$BATS_TEST_DIRNAME/sample_vue/vite.config.sample" 'vite.config.ts'
  cp "$BATS_TEST_DIRNAME/sample_vue/vitest_vue.sample" 'CounterItem.vue'
  mkdir '__test__'
  cp "$BATS_TEST_DIRNAME/sample_vue/vitest_vue_test_pass.sample" \
    './__test__/CounterItem.test.ts'
  run run_ci_project 'vitest'
  [ "$status" -eq 0 ]
}

@test "vue_fail()" {
  cp "$BATS_TEST_DIRNAME/sample_vue/vite.config.sample" 'vite.config.ts'
  cp "$BATS_TEST_DIRNAME/sample_vue/vitest_vue.sample" 'CounterItem.vue'
  mkdir '__test__'
  cp "$BATS_TEST_DIRNAME/sample_vue/vitest_vue_test_fail.sample" \
    './__test__/CounterItem.test.ts'
  run run_ci_project 'vitest'
  [ "$status" -ne 0 ]
}

@test "vue_no_tests()" {
  run run_ci_project 'vitest'
  [ "$status" -eq 0 ]
}
