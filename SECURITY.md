# Security Policy

## Reporting a vulnerability

Use the **Security** tab of this repository to open a private advisory. Do not open a public issue
for a vulnerability. Include the affected code path and steps to reproduce.

## Handling credentials

This service needs a OneSignal REST API key and a Stellar secret key. Treat both as secrets:

- Never commit them, including in Dockerfiles, `codemagic.yaml` or documentation examples.
- Command-line arguments are visible to other processes. Use a secret manager or a local, ignored
  environment file in production.
- Rotate a key immediately if it may have been exposed.

Example values in this repository are placeholders. The `notification/` directory holds runtime
state and is ignored by Git.
