#!/bin/bash

while true; do
    echo "DevOps Toolkit Menu (WSL)"
    echo "1. Docker Manager"
    echo "2. System Monitor"
    echo "3. Backup & Restore"
    echo "4. Exit"
    read -p "Enter your choice: " choice

    case $choice in
        1) bash scripts/docker_manager.sh ;;
        2) python3 scripts/system_monitor.py ;;
        3) bash scripts/backup_restore.sh ;;
        4) exit ;;
        *) echo "Invalid choice" ;;
    esac
done
