#!/bin/bash
set -e

PORT=${PORT:-8080}
UUID=${UUID:-}
WS_PATH=${WS_PATH:-/vless}
LOG_LEVEL=${LOG_LEVEL:-warning}

if [ -z "$UUID" ]; then
  echo "错误：必须设置环境变量 UUID"
  exit 1
fi

if [[ "$WS_PATH" != /* ]]; then
  WS_PATH="/$WS_PATH"
fi

echo "========================================"
echo " sing-box VLESS + WebSocket 启动中"
echo "========================================"
echo " UUID      : $UUID"
echo " Port      : $PORT"
echo " WS Path   : $WS_PATH"
echo " Log Level : $LOG_LEVEL"
echo "========================================"

export PORT UUID WS_PATH LOG_LEVEL
envsubst < /etc/sing-box/config.json.template > /etc/sing-box/config.json

exec sing-box run -c /etc/sing-box/config.json
