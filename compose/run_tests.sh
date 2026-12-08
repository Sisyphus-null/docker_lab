#!/bin/bash
# 一键跑测试：起环境 -> 等就绪 -> 在测试容器里跑 pytest -> 无论成败都清场
set -e

cd ~/docker-lab/compose
trap 'cd ~/docker-lab/compose && docker compose down -v' EXIT

echo "== 1. 起环境（先清后起） =="
docker compose down -v
docker compose up -d

echo "== 2. 等数据库就绪 =="
for i in $(seq 60); do
  if docker exec cdb mysqladmin -uroot -p123456 ping 2>/dev/null | grep -q alive; then
    echo "db ready (${i}s)"
    break
  fi
  sleep 1
done
sleep 2

echo "== 3. 跑接口用例（测试自己也在容器里） =="
docker compose run --rm --build test

echo "ALL PASS（环境已在退出时自动清场）"
