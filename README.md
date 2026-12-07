# Network Intrusion Detection System (Suricata)

CodeAlpha Cyber Security Internship - Task 4

## Overview
A network-based intrusion detection system built with Suricata on Kali Linux (VMware). It detects suspicious activity using custom rules, monitors traffic live, and automatically blocks an attacker's IP.

## Lab Setup
- IDS machine: Kali Linux (Suricata 8.0.8), interface eth0
- Attacker machine: Metasploitable2 (same virtual network)

## Steps
1. Installed Suricata: `sudo apt install suricata -y`
2. Updated rules (69650 rules loaded): `sudo suricata-update`
3. Wrote custom rules in `local.rules` (ICMP ping and SSH connection attempt)
4. Tested config: `sudo suricata -T -c /etc/suricata/suricata.yaml`
5. Started live monitoring: `sudo suricata -c /etc/suricata/suricata.yaml -s /etc/suricata/rules/local.rules -i eth0`
6. Watched alerts: `sudo tail -f /var/log/suricata/fast.log`

## Custom Rules
- `ICMP Ping Detected` (sid 1000001)
- `SSH Connection Attempt` (sid 1000002)

## Response Mechanism
`block.sh` watches the alert log. When it sees an SSH Connection Attempt, it blocks the source IP using iptables.

## Results

### 1. Suricata version
![version](01_version.png)

### 2. Rules update
![update](02_update.png)

### 3. Config test and engine started
![engine](03_test_and_engine_started.png)

### 4. Alerts detected
![alerts](04_alerts.png)

### 5. Attacker IP blocked
![blocked](06_blocked.png)

### 6. Ping after block (100% packet loss)
![ping](07_ping_loss.png)

## Files
- `local.rules`: custom detection rules
- `block.sh`: automatic IP blocking script

## Disclaimer
Built and tested only in my own isolated lab for learning.

Author: Aman Zareef
