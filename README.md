# chain-snapshots

Snapshots every 6 hours from a sentry, never the signer. zstd + sha256,
7 rolling, weekly restore test.

A snapshot taken mid-write can be corrupt: stop the node first.
