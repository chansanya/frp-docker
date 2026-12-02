#!/bin/sh
set -e

# 默认运行服务端 frps，用 FRP 环境变量切换（frps / frpc）
FRP="${FRP:-frps}"

case "${FRP}" in
  frps|frpc)
    ;;
  *)
    echo "Error: FRP 必须是 frps 或 frpc，当前值: '${FRP}'" >&2
    exit 1
    ;;
esac

# 可选的配置文件路径，默认 /frp/<FRP>.toml
CONFIG="${FRP_CONFIG:-/frp/${FRP}.toml}"

if [ ! -x "/frp/${FRP}" ]; then
  echo "Error: 未找到可执行文件 /frp/${FRP}" >&2
  exit 1
fi

echo "Starting ${FRP} with config ${CONFIG}"
exec "/frp/${FRP}" -c "${CONFIG}"
