#!/bin/bash
echo "DevOps Toolkit - Service Manager"
echo "Enter service name (systemd or Docker):"
read service
echo "Enter action (start/stop/status/restart):"
read action

if docker ps -a --format '{{.Names}}' | grep -w $service > /dev/null; then
    docker $action $service
else
    sudo service $service $action
fi

echo "$(date) - Action: $action on $service" >> ../logs/service_log.txt

