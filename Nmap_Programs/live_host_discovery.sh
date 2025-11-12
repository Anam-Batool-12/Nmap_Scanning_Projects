#!/usr/bin/env bash
set -euo pipefail

TARGET="${1:-}"
if [[ -z "$TARGET" ]]; then
  echo "Usage: $0 <target-subnet-or-host>  e.g. $0 192.168.1.0/24"
  exit 1
fi

echo "Reminder: Only scan networks you own or have explicit permission to test."
read -r -p "Do you have permission to scan $TARGET ? Type 'yes' to continue: " CONFIRM
if [[ "$CONFIRM" != "yes" ]]; then
  echo "Aborted. Get permission before scanning."
  exit 2
fi

if ! command -v nmap &>/dev/null; then
  echo "nmap not found. Install nmap and try again."
  exit 3
fi

nmap -sn -R "$TARGET"
nmap -sV "$TARGET"

exit 0

