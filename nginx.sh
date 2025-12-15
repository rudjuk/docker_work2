#!/usr/bin/env bash

# /nginx.sh start - стартує 10 процесів nginx
# /nginx10.sh status - продивитись статус 10 процесів nginx
# /nginx10.sh stop - зупиняє 10 процесів nginx



set -euo pipefail

ACTION="${1:-}"
IMAGE="nginx"
BASE_PORT=8080

usage() {
  echo "Usage: $0 start|stop|status"
  exit 1
}

case "$ACTION" in
  start)
    for i in {1..10}; do
      name="nginx-$i"
      port=$((BASE_PORT + i))

      # Якщо контейнер уже існує — просто запускаємо
      if docker ps -a --format '{{.Names}}' | grep -qx "$name"; then
        docker start "$name" >/dev/null
      else
        docker run -d --name "$name" -p "${port}:80" "$IMAGE" >/dev/null
      fi

      echo "Started $name -> http://localhost:${port}"
    done
    ;;

  stop)
    # Зупиняє і видаляє тільки nginx-1..nginx-10
    for i in {1..10}; do
      name="nginx-$i"
      docker rm -f "$name" >/dev/null 2>&1 || true
      echo "Removed $name"
    done
    ;;

  status)
    docker ps -a --filter "name=^/nginx-" --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"
    ;;

  *)
    usage
    ;;
esac
