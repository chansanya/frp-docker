<div align="center">

## FRP Docker Deploy

<img src="https://img.shields.io/badge/platform-Linux-blue" alt="Platform">
<img src="https://img.shields.io/badge/language-Docker-yellow" alt="Language">
<img src="https://img.shields.io/github/actions/workflow/status/chansanya/frp-docker/docker-publish.yml" alt="GitHub Actions">

</div>

基于 [frp](https://github.com/fatedier/frp) 的 Docker 部署项目，可用一个镜像运行 frps（服务端）或 frpc（客户端），并通过 GitHub Actions 自动构建推送到 Docker Hub、同时生成可离线导入的 Release 包。

## 自动构建（GitHub Actions）

每次推送到 `master` 分支、打 `v*` tag，或在 Actions 页面手动运行，都会自动：

1. 拉取 frp 最新版本并构建镜像
2. 推送到 Docker Hub：`lhyan/frp:latest` 与 `lhyan/frp:<版本号>`
3. 导出离线镜像包并上传到 GitHub Release

### 配置密钥

在仓库 `Settings → Secrets and variables → Actions` 添加：

| Name | Value |
|------|-------|
| `DOCKERHUB_USERNAME` | Docker Hub 用户名 |
| `DOCKERHUB_TOKEN` | Docker Hub 访问令牌（Read & Write 权限） |

## 离线导入镜像

前往 [Releases](https://github.com/chansanya/frp-docker/releases) 下载 `frp-<版本号>.tar.gz`，在离线机器上导入：

```bash
docker load -i frp-0.72.0.tar.gz
```

导入后得到 `lhyan/frp:latest` 与 `lhyan/frp:<版本号>` 两个 tag。

## 环境变量

| 变量 | 默认值 | 说明 |
|------|--------|------|
| `FRP` | `frps` | 运行 `frps`（服务端）或 `frpc`（客户端） |
| `FRP_CONFIG` | `/frp/<FRP>.toml` | 自定义配置文件路径 |

## 自行编译示例

### FRPS
```yaml
version: '3.8'
services:
  frps:
    image: frp-service:latest
    build:
      context: .
      dockerfile: Dockerfile
    environment:
      - FRP=frps  # 指定运行 frps 服务端
#    volumes:
#      - ./frps.toml:/frp/frps.toml  # 挂载自定义配置
    ports:
      - "7000:7000"
      - "7001:7001"
      - "7500:7500"
      - "7002-7010:7002-7010"
    restart: unless-stopped
```

## 使用 docker 镜像

### FRPC
```yaml
version: '3.8'
services:
  frpc:
    image: lhyan/frp:latest # 使用编译好的镜像
    environment:
      - FRP=frpc
    volumes:
      - ./frpc.toml:/frp/frpc.toml
    restart: unless-stopped
    network_mode: host
```

## Windows 服务自启

[下载 WinSW](https://github.com/winsw/winsw/releases)

以 Frp 客户端为例：

修改文件名为 `FrpcService`

**安装**
```shell
FrpcService.exe install
```

**启动**
```shell
FrpcService.exe start
```

打开 Windows 服务找到 `FrpcService` 点击启动。
