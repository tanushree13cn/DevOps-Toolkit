#!/bin/bash

echo "Backup & Restore Utility"

# Ask for source directory
read -p "Enter source directory (full path, e.g., /home/tanu/DevOps-Toolkit/logs): " src

# Ask for action
read -p "Enter action (backup/restore): " action

# Absolute backups folder
backup_dir="/home/tanu/DevOps-Toolkit/backups"
mkdir -p "$backup_dir"

# Check if source exists
if [ ! -d "$src" ]; then
    echo "Source directory does not exist!"
    exit 1
fi

if [ "$action" == "backup" ]; then
    dest="$backup_dir/$(basename $src)-$(date +%F-%T)"
    mkdir -p "$dest"
    cp -r "$src/"* "$dest/" 2>/dev/null
    echo "Backup completed at $dest"
elif [ "$action" == "restore" ]; then
    echo "Available backup folders:"
    ls "$backup_dir"
    read -p "Enter backup folder name: " folder
    if [ ! -d "$backup_dir/$folder" ]; then
        echo "Backup folder does not exist!"
        exit 1
    fi
    cp -r "$backup_dir/$folder/"* "$src/"
    echo "Restore completed from $backup_dir/$folder"
else
    echo "Invalid action! Use 'backup' or 'restore'."
fi
