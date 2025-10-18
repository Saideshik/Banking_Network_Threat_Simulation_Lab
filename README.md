# Banking Network Threat Simulation Lab

**Project goal:** Build a self-contained virtual lab simulating a small bank network, with firewall (pfSense), IDS/IPS (Snort), SIEM (Splunk), packet analysis (Wireshark), and an attacker VM (Kali). Use this repo to reproduce the lab later, run demo attacks, and generate detection & incident reports.

This archive contains:
- Architecture diagram (architecture.png)
- Step-by-step setup instructions
- Snort example rules (snort/snort.rules)
- Splunk search queries and dashboard notes (splunk/)
- Wireshark filter cheatsheet (wireshark/filters.txt)
- Attack simulation scripts (attacks/)
- Incident report template (report/incident_report_template.md)
- Demo playbook & runbook (docs/runbook.md)
- Helpful tips, references, and checklist

**Important:** This repo provides guidance and scripts to *simulate* and *educate*. Do not run attacks on networks or hosts you do not own or have explicit permission to test.

---

## Quick structure
- `architecture.png` : visual network layout
- `docs/step_by_step.md` : main instructions to set up VMs and connect components
- `snort/snort.rules` : sample Snort rules
- `splunk/searches.txt` : example Splunk queries to detect attacks
- `attacks/` : scripts to simulate scanning & brute-force (for demo purpose)
- `report/incident_report_template.md` : incident report template
- `LICENSE` : MIT license

---

## How to use
1. Extract the zip and read `docs/step_by_step.md`.
2. Create VMs (pfSense, Splunk, Kali, Windows/Linux client) using VMware/VirtualBox.
3. Follow setups in the docs to configure networking, Snort, Splunk forwarders.
4. Start the Splunk VM and pfSense, then run the attack scripts from the Kali VM to generate alerts.
5. Use `report/incident_report_template.md` to capture evidence and mitigation steps.

If you want I can also produce a short demo video script you can record while running the lab.

Good luck — and stay safe and legal!
