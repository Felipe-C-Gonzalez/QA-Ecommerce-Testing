import js from '@eslint/js';
import { defineConfig } from 'eslint/config';
import globals from 'globals';
import playwright from 'eslint-plugin-playwright';
import tseslint from 'typescript-eslint';
import eslintConfigPrettier from 'eslint-config-prettier/flat';

export default defineConfig([
  {
    ignores: ['**/node_modules/**', '**/playwright-report/**', '**/test-results/**'],
  },
  {
    files: ['**/*.ts'],
    extends: [js.configs.recommended, tseslint.configs.recommended],
    languageOptions: {
      globals: globals.node,
    },
  },
  {
    files: ['tests/e2e/**/*.spec.ts'],
    extends: [playwright.configs['flat/recommended']],
  },
  eslintConfigPrettier,
]);
