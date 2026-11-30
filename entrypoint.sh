#!/bin/sh
set -eu

CONF=/leanote/conf/app.conf
SECRET_FILE=/leanote/data/.app_secret

# 每个实例首次启动时生成独立密钥，并持久化到数据卷，避免镜像内固定密钥
if [ ! -s "$SECRET_FILE" ]; then
    head -c 48 /dev/urandom | od -An -tx1 | tr -d ' \n' > "$SECRET_FILE"
fi
SECRET=$(cat "$SECRET_FILE")
sed -i "s|^app.secret=.*|app.secret=${SECRET} #|" "$CONF"

exec sh /leanote/bin/run.sh
