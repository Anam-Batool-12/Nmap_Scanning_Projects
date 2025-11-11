#!/usr/bin/env bash
set -euo pipefail

echo "This program is based on Target Specification in Nmap"
echo

list=(
  "nmap 192.168.1.1 — Scan a single IP"
  "nmap 192.168.1.1 192.168.2.1 — Scan specific IPs"
  "nmap 192.168.1.1-254 — Scan a range"
  "nmap scanme.nmap.org — Scan a domain"
  "nmap 192.168.1.0/24 — Scan using CIDR notation"
  "nmap -iL targets.txt — Scan targets from a file"
  "nmap -iR 100 — Scan 100 random hosts"
  "nmap --exclude 192.168.1.1 — Exclude listed hosts"
)

echo "Here are some basic specifications:"
i=1
for item in "${list[@]}"; do
  printf "%2d) %s\n" "$i" "$item"
  ((i++))
done

echo
echo "NOTE: Only scan hosts/networks you own or have permission to test."
read -r -p "Enter a number to run that example, or type a full custom nmap command (or press Enter to exit): " choice

if [[ -z "${choice:-}" ]]; then
  echo "No choice entered. Exiting."
  exit 0
fi


  echo "Cancelled. Nothing was run."
fi

echo "Done."

