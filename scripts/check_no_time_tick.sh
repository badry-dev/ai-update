#!/usr/bin/env bash
# Ban time.Tick: it cannot be stopped, so the timer leaks after cancel.
# Fix: time.NewTicker(...) with defer ticker.Stop().
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
matches="$(grep -RIn --include='*.go' 'time\.Tick(' "$root" || true)"
if [[ -n "$matches" ]]; then
	echo "error: time.Tick leaks; use time.NewTicker and defer Stop() so cancel releases the timer" >&2
	echo "$matches" >&2
	exit 1
fi
