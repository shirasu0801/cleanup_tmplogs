#!/bin/bash

# ログを保持する日数
RETENTION_DAYS=30

# クリーンアップ対象のディレクトリ
LOG_DIR="/var/log/myapp"

# 指定日数より古いファイルを検索して削除 (findコマンドの-type fでファイルのみ対象)
echo "Cleaning up logs older than $RETENTION_DAYS days in $LOG_DIR..."

find "$LOG_DIR" -type f -name "*.log" -mtime +$RETENTION_DAYS -delete

echo "Cleanup complete."