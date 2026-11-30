# Port Scan Simulation with Nmap

This document outlines how to simulate a port scanning attack from a second EC2 instance in your lab.

> Use this simulation only in an isolated AWS lab account and against resources you own.

## 1. Launch a Second EC2 (Attacker)

- Launch an EC2 instance in the same VPC
- Use the same key pair so you can SSH in
- Install nmap:
```bash
sudo yum install -y nmap
```

## 2. Run Port Scan on Target Instance

From the attacker instance:
```bash
nmap -Pn -sS -p 22,80,443 <TARGET_INSTANCE_PRIVATE_IP>
```

The scan should target the private IP of the lab EC2 instance. Stop the simulation after the finding is recorded.

## 3. Observe GuardDuty

- Go to AWS Console → GuardDuty → Findings
- Look for Recon:EC2/Portscan or similar
- This will trigger your Lambda auto-remediation if set up
