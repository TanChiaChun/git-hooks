import perfectionist from 'eslint-plugin-perfectionist'
import { defineConfig, globalIgnores, includeIgnoreFile } from 'eslint/config'
import globals from 'globals'
import { fileURLToPath } from 'node:url'
import tseslint from 'typescript-eslint'

const gitignorePath = fileURLToPath(new URL('.gitignore', import.meta.url))

export default defineConfig([
  includeIgnoreFile(gitignorePath, { gitignoreResolution: true }),
  globalIgnores(['git-hooks/']),

  tseslint.configs.recommended,
  perfectionist.configs['recommended-natural'],

  {
    languageOptions: { globals: { ...globals.node } },
    rules: {
      '@typescript-eslint/explicit-function-return-type': 'error',
      'no-duplicate-imports': ['error', { allowSeparateTypeImports: false }],
    },
  },
])
