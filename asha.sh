#!/bin/bash

# Configuration - CHANGE THIS to your actual interface
INTERFACE="eth0"

echo "[*] Bringing interface DOWN..."
sudo ip link set dev $INTERFACE down

echo "[*] Changing MAC address to RANDOM..."
sudo macchanger -r $INTERFACE
# Alternative: completely random vendor too:
# sudo macchanger -A $INTERFACE

echo "[*] Bringing interface UP..."
sudo ip link set dev $INTERFACE up

echo "[*] Flushing old IP addresses..."
sudo ip addr flush dev $INTERFACE

echo "[*] Requesting NEW random IP via DHCP..."
sudo dhclient -v $INTERFACE

echo ""
echo "====== RESULTS ======"
echo "New MAC:    $(ip link show $INTERFACE | grep ether | awk '{print $2}')"
echo "New IP:     $(ip -4 addr show $INTERFACE | grep inet | awk '{print $2}')"
echo "======================"