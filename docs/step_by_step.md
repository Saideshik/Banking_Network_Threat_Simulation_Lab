# Step-by-step Setup (Overview)

This guide assumes you will run VMs locally using VMware Workstation/Player or VirtualBox.
Allocate at least 16 GB RAM to the host and ~8-12 GB RAM to the lab VMs combined.

## VMs required
1. **pfSense** (Router/Firewall) — 2 network adapters (WAN + LAN)
   - CPU: 1-2 vCPU, RAM: 1-2GB, Disk: 10GB
2. **Splunk (Ubuntu or Windows)** — SIEM server
   - CPU: 2 vCPU, RAM: 4GB, Disk: 40GB
3. **Kali Linux** — Attacker machine
   - CPU: 1 vCPU, RAM: 2GB, Disk: 20GB
4. **Windows 10 / Ubuntu Client** — Victim machine
   - CPU: 1 vCPU, RAM: 2GB, Disk: 20GB

## Networking
- pfSense WAN: NAT/Internet (connects host internet)
- pfSense LAN: Host-only / internal network (e.g., 192.168.10.0/24)
- Assign static IPs:
  - pfSense LAN: 192.168.10.1
  - Splunk VM: 192.168.10.10
  - Windows Client: 192.168.10.20
  - Kali Attacker (if testing from outside): NAT or separate VM with access to WAN side

## High-level steps
1. Install pfSense, configure WAN/LAN.
2. Install Snort package on pfSense and enable on WAN/LAN.
3. Install Splunk enterprise/free on Ubuntu; open UI at http://<splunk-ip>:8000
4. Forward pfSense logs to Splunk via syslog (Remote Logging).
5. Install Splunk Universal Forwarder on Windows client to send Windows Event Logs.
6. Configure Snort to log alerts to syslog or local file; forward Snort alerts to Splunk.
7. Use Wireshark on the host to capture LAN traffic.
8. Run attack scripts from Kali (nmap, hydra) and verify alerts in Splunk and Snort.

## Notes on safety
- Use this lab in an isolated network.
- Do not run active exploits against external services.
- Keep snapshots of VMs so you can revert after testing.
