# Cowchain Farm — notification service

[![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

<div align="center">
  <img src="cowchain_farm.png" alt="Cowchain Farm" width="480">
  <p>Watches Cowchain Farm contract events and delivers OneSignal push notifications.</p>
</div>

## Overview

This is a long-running Dart CLI. It polls the Soroban testnet for events emitted by the Cowchain
Farm contract, groups them into notification jobs, and sends alerts through the OneSignal REST API.
When an auction registration period ends, the service also invokes `finalize_auction` on chain
using the configured admin key.

Related repositories in the [CowChain Farm organization](https://github.com/orgs/CowChain-Farm/repositories):

| Repository | Purpose |
| --- | --- |
| `cowchain-farm-soroban` | Contract that emits the events |
| `CowChain_app` | Flutter client |
| `CowChain_alert` | This notification service |

## Notifications

| Event | Recipient | Message |
| --- | --- | --- |
| Feeding due | Cow owner | One or more cows are hungry |
| Auction won | Winning bidder | Auction settled, cow is theirs |
| Auction completed | Previous owner | Funds transferred |
| Outbid refund | Bidder | Bid refunded |

To receive alerts, users register their Stellar public key in the mobile app. All event state is
kept on disk in a local `notification/` directory so the service can resume after a restart.

## Prerequisites

- Dart 3.1.2 or newer.
- A OneSignal app, its REST API key and an Android channel ID.
- The deployed contract address and an admin Stellar secret key for auction finalization.
- Network access to the Soroban RPC endpoint.

```shell
dart --version
dart pub get
```

## Run

```shell
dart run bin/cowchain_farm_alert.dart \
  --soroban \
  --app-id <onesignal-app-id> \
  --restapi-key <onesignal-rest-api-key> \
  --channel-id-android <android-channel-id> \
  --notification-color FFFFAC45 \
  --soroban-contract-address <contract-address> \
  --stellar-seed <admin-secret-key> \
  --interval 60
```

Run `dart run bin/cowchain_farm_alert.dart --help` for the full option list. The default poll
interval is 30 seconds. `--ibiza` and `--estonia` are developer-only flags that exercise local
file reads and writes; they do not contact the network.

> Secrets passed on the command line are visible in process listings. In production, wrap the
> process with a secret manager or an ignored environment file and inject the values at runtime.
> Never commit credentials. See [SECURITY.md](SECURITY.md).

## State files

| File | Contents |
| --- | --- |
| `notification/ledger.txt` | Last processed ledger sequence |
| `notification/auction.txt` | Pending auction, refund and registration jobs |
| `notification/activities.txt` | Pending feeding reminders |

These files are ignored by Git. Delete them to force a fresh event scan.

## Build

Dart cannot cross-compile, so native executables are produced per platform with
[Codemagic](https://codemagic.io) (see [`codemagic.yaml`](codemagic.yaml)):

```shell
dart compile exe bin/cowchain_farm_alert.dart -o cowchain
```

## Deploy

A minimal container image can run the compiled executable:

```dockerfile
FROM alpine:latest
RUN apk add --no-cache libc6-compat
RUN mkdir /app
WORKDIR /app
COPY cowchain /app/cowchain
RUN chmod +x /app/cowchain
ENTRYPOINT ["/app/cowchain"]
```

Pass configuration at runtime rather than baking secrets into the image:

```shell
docker run --rm \
  -e ONESIGNAL_APP_ID=<app-id> \
  -e ONESIGNAL_REST_API_KEY=<key> \
  cowchain \
  --soroban \
  --app-id "$ONESIGNAL_APP_ID" \
  --restapi-key "$ONESIGNAL_REST_API_KEY" \
  --soroban-contract-address <contract-address> \
  --stellar-seed <admin-secret-key> \
  --interval 60
```

Mount a volume at the working directory if you want the `notification/` state to survive
container restarts.

## Development

See [CONTRIBUTING.md](CONTRIBUTING.md) for checks and conventions, and
[CHANGELOG.md](CHANGELOG.md) for release history.

## License

Distributed under the [MIT License](LICENSE).
