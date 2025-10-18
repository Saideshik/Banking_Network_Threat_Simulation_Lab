# Runbook / Demo Playbook (docs/runbook.md)

## Objective
Demonstrate detection of a port scan and an SSH brute-force attempt, and show SIEM alerting and incident recording.

## Steps
1. Ensure Splunk and pfSense are running and reachable.
2. Start packet capture on host with Wireshark (capture on pfSense LAN interface).
3. From Kali:
   - Run a TCP SYN scan against the Windows client:
     nmap -sS -p- 192.168.10.20
   - Observe Snort alerts and Splunk dashboards.
4. From Kali:
   - Attempt SSH brute-force (if SSH enabled on victim):
     hydra -l administrator -P /usr/share/wordlists/rockyou.txt ssh://192.168.10.20 -t 4
   - Observe threshold rules and Splunk count increases.
5. Use Splunk searches in `splunk/searches.txt` to filter alerts.
6. Document evidence, generate incident report.

## Expected outcomes
- Snort generates alerts for SYN scan and brute-force.
- Splunk ingests logs and shows alerts on dashboard.
- Wireshark captures traffic for packet-level evidence.
