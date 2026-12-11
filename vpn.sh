#!/bin/bash

echo "AUTO VPN STARTER"

echo "1. Connect VPN"
echo "2. Disconnect VPN"
echo "3. Show My IP"
echo "4. Exit"

read -p "Enter your choice: " choice

case $choice in
    1)
        read -p "Enter VPN configuration name: " config
        sudo wg-quick up "$config"
        ;;
    2)
        read -p "Enter VPN configuration name: " config
        sudo wg-quick down "$config"
        ;;
    3)
        curl -s https://api.ipify.org
        echo
        ;;
    4)
        echo "Exiting..."
        exit 0
        ;;
    *)
        echo "Invalid choice"
        ;;
esac
