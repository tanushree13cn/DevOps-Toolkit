#!/bin/bash

echo "Docker Manager"
echo "=============="
echo "1. List running containers"
echo "2. List all containers (including stopped)"
echo "3. Start a container"
echo "4. Stop a running container"
echo "5. Show available images"
echo "6. Remove a container"
echo "7. Exit"

read -p "Choose an option: " option

case $option in
  1)
    docker ps
    ;;
  2)
    docker ps -a
    ;;
  3)
    read -p "Enter container ID/name to start: " cid
    docker start $cid
    ;;
  4)
    read -p "Enter container ID/name to stop: " cid
    docker stop $cid
    ;;
  5)
    docker images
    ;;
  6)
    read -p "Enter container ID/name to remove: " cid
    docker rm $cid
    ;;
  7)
    echo "Exiting..."
    ;;
  *)
    echo "Invalid option"
    ;;
esac



