#!/bin/bash
# ==========================================
# Basic Packet-Filtering Firewall Setup
# Author: Nithyananthan Nagarajan
# ==========================================

echo "[+] Flushing existing iptables rules..."
iptables -F
iptables -X
iptables -t nat -F
iptables -t nat -X

echo "[+] Setting default policies to DROP..."
iptables -P INPUT DROP
iptables -P FORWARD DROP
iptables -P OUTPUT ACCEPT

echo "[+] Allowing loopback traffic..."
iptables -A INPUT -i lo -j ACCEPT

echo "[+] Allowing established and related connections..."
iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

echo "[+] Allowing SSH (22)..."
iptables -A INPUT -p tcp --dport 22 -m conntrack --ctstate NEW -j ACCEPT

echo "[+] Allowing HTTP (80)..."
iptables -A INPUT -p tcp --dport 80 -m conntrack --ctstate NEW -j ACCEPT

echo "[+] Allowing HTTPS (443)..."
iptables -A INPUT -p tcp --dport 443 -m conntrack --ctstate NEW -j ACCEPT

echo "[+] Blocking FTP (21) and Telnet (23)..."
iptables -A INPUT -p tcp --dport 21 -j DROP
iptables -A INPUT -p tcp --dport 23 -j DROP

echo "[+] Logging dropped packets..."
iptables -A INPUT -j LOG --log-prefix "IPTABLES-DROPPED: " --log-level 4

echo "[+] Firewall rules applied successfully."
