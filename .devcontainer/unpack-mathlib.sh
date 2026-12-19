#!/bin/sh
# Unpack Mathlib's compiled files, which onCreateCommand downloaded.
#
# They do not fit while the codespace is being created:
# a new machine's 32 GB disk is then mostly filled with preloaded Docker images,
# which GitHub removes some time later. So wait for that before unpacking.
set -eu

needed_kb=$((9 * 1024 * 1024))
waited=0
df -h /workspaces
while [ "$(df --output=avail --block-size=1K /workspaces | tail --lines=1)" -lt "$needed_kb" ]; do
  if [ "$waited" -ge 900 ]; then
    echo "Not enough free disk space to unpack Mathlib. To try again, run: $0"
    exit 1
  fi
  echo "Waiting for free disk space before unpacking Mathlib..."
  sleep 30
  waited=$((waited + 30))
done

lake exe cache get
echo "Mathlib is ready."
