#!/bin/bash
# attacks/scan.sh
# Simple Nmap scanning script for demo (run from Kali)
if [ -z "$1" ]; then
  echo "Usage: ./scan.sh <target-ip>"
  exit 1
fi
TARGET=$1
echo "[*] Running fast SYN scan on $TARGET"
nmap -sS -T4 -p- --open -Pn $TARGET
echo "[*] Running version scan on common ports"
nmap -sV -p22,80,443,3389 $TARGET
