# Contributing

Thanks for helping improve the Cowchain Farm notification service.

## Workflow

1. Branch from `master` and keep changes focused.
2. Add or update tests when changing event parsing or notification payloads.
3. Run the local checks before opening a pull request.
4. Update `CHANGELOG.md` for user-visible changes.

## Local checks

```shell
dart pub get
dart analyze
dart test
```

## Conventions

- Keep network endpoints and credential handling in one place; do not hard-code secrets.
- Event field names must match the Soroban contract exactly. When the contract changes, update
  the parser and the README in the same pull request.
- State files belong in `notification/`, which is ignored by Git.
- Do not add example keys that look real; use obvious placeholders such as `<app-id>`.

## Reporting issues

Include the Dart version, the command used (with secrets removed), the last processed ledger and
the relevant log lines.
