#!/bin/bash
echo "Docker Manager"
read -p "Enter Docker action (pull/run/stop/rm): " action
read -p "Enter image/container name: " name

docker $action $name
echo "$(date) - Docker action: $action on $name" >> ../logs/service_log.txt
