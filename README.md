# VLESS + WebSocket 通用 Docker 项目

支持 **Xray** 和 **sing-box** 双内核的 VLESS + WebSocket 节点，通过 Docker 一键部署。

适用于普通 VPS、Docker Compose、Railway、Render、Fly.io 等任何支持 Docker 的平台。

---

## ⚠️ 重要声明

- 本项目仅供学习与个人合法使用。
- 请遵守当地法律法规及所使用平台的服务条款。
- 作者不对使用本项目产生的任何后果负责。

---

## 功能特点

- 同时支持 Xray 和 sing-box 两个后端
- 完全通过环境变量配置
- 支持自定义端口与 WebSocket 路径
- 内置健康检查
- Docker Compose 一键切换内核
- 轻量、启动快速

---

## 快速开始

### 1. 生成 UUID
```bash
uuidgen
# 或
cat /proc/sys/kernel/random/uuid

2. 配置环境变量bash

cp .env.example .env
nano .env   # 填入你的 UUID 和随机路径

3. 启动服务（选择内核）使用 Xray：bash

docker compose --profile xray up -d --build

使用 sing-box（推荐）：bash

docker compose --profile sing-box up -d --build

环境变量说明环境变量
必填
默认值
说明
UUID
是
无
VLESS 用户的唯一标识符（UUID）。必须设置。
PORT
否
8080
容器内部监听端口。
WS_PATH
否
/vless
WebSocket 路径，强烈建议改为随机路径（如 /vless-a8f3k2p9）。
LOG_LEVEL
否
warning
日志级别：debug / info / warning / error / none。

.env 示例：bash

UUID=xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx
PORT=8080
WS_PATH=/vless-a8f3k2p9
LOG_LEVEL=warning

客户端配置地址：服务器 IP 或域名
端口：映射的端口（默认 8080）
协议：VLESS
UUID：你设置的 UUID
传输：WebSocket
路径：你设置的 WS_PATH
TLS：关闭（前面有反代/CDN 再开启）

分享链接示例：

vless://UUID@IP:8080?encryption=none&security=none&type=ws&path=%2Fvless-a8f3k2p9#VLESS-WS

内核选择建议特性
Xray
sing-box
成熟稳定
非常成熟
较新但活跃
资源占用
稍高
更轻量
配置可读性
中等
更好
后续扩展性
强
更强
推荐场景
追求稳定
追求现代化与轻量

常见命令bash

# 查看日志
docker compose logs -f

# 停止服务
docker compose --profile xray down
docker compose --profile sing-box down

# 更新镜像后重建
docker compose --profile sing-box up -d --build

LicenseMIT

---

### 2. .env.example

```bash
# 必填
UUID=xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx

# 可选
PORT=8080
WS_PATH=/vless
LOG_LEVEL=warning
