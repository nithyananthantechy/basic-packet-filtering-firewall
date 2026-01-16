#!/bin/bash
# Firewall Testing Script

TARGET="127.0.0.1"

echo "[+] Scanning allowed ports..."
nmap -p 22,80,443 $TARGET

echo "[+] Scanning blocked ports..."
nmap -p 21,23,25,3306 $TARGET

echo "[+] Testing Telnet port with netcat..."
nc -zv $TARGET 23 || echo "Telnet blocked as expected"

echo "[+] Firewall testing completed."
