#!/usr/bin/env bash
# 发布脚本：在项目目录下执行，构建镜像并替换容器
# 用法：./deploy.sh <容器名> <宿主端口> <镜像名>
# 例：  ./deploy.sh test-blog 19020 test-blog:latest
set -euo pipefail

NAME="${1:?用法: deploy.sh <容器名> <宿主端口> <镜像名>}"
PORT="${2:?用法: deploy.sh <容器名> <宿主端口> <镜像名>}"
IMAGE="${3:?用法: deploy.sh <容器名> <宿主端口> <镜像名>}"

echo "===== 构建镜像 ${IMAGE} ====="
docker build -t "${IMAGE}" .

echo "===== 停止并移除旧容器 ${NAME} ====="
docker rm -f "${NAME}" 2>/dev/null || true

echo "===== 启动容器 ${NAME} (宿主 ${PORT} -> 容器 80) ====="
docker run -d \
  --name "${NAME}" \
  --restart unless-stopped \
  -p "${PORT}:80" \
  "${IMAGE}"

echo "===== 容器状态 ====="
docker ps --filter "name=^/${NAME}$" --format 'table {{.Names}}\t{{.Status}}\t{{.Ports}}'
