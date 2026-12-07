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

### 2. 配置环境变量
```bash
cp .env.example .env
nano .env   # 填入你的 UUID 和随机路径

### 3. 启动服务（选择内核）
#### xray
```bash
docker compose --profile xray up -d --build
