# 本地 / 服务器编译

GitHub 免费 runner 只有 99GB 构建卷，LineageOS 22.2 全树要 120–150GB，装不下。
所以正式编译放在自己的机器上。

## 硬件要求

| 项 | 最低 | 舒服 |
| --- | --- | --- |
| CPU | 4 核 | 6–8 核（R5 5600 够用） |
| 内存 | 16 GB | 32 GB（链接阶段吃内存） |
| 磁盘 | 200 GB 空闲 | 250 GB SSD |
| 系统 | Ubuntu 22.04 / 24.04 | 同左 |

机械盘能跑但不建议，源码树随机读写很多。

## 依赖

```bash
sudo apt update
sudo apt install -y bc bison build-essential ccache curl flex git gnupg gperf \
  imagemagick libelf-dev libssl-dev libxml2-utils lz4 lzop pngcrush rsync \
  schedtool squashfs-tools xsltproc zip zlib1g-dev libncurses-dev python3
```

## 跑

```bash
git clone git@github.com:DiamondP-Ser/OrbitUI.git
cd OrbitUI

# 先编系统镜像，验证链路
./scripts/build-local.sh systemimage

# 通了再出完整卡刷包
./scripts/build-local.sh bacon
```

建议套 tmux：`tmux new -s build`，断了也不影响。

## 或者：把服务器挂成 GitHub 的自托管 runner

仓库 Settings → Actions → Runners → New self-hosted runner，按提示在服务器上跑两条命令。
之后 GitHub 上点 Run workflow，实际是在你的服务器上编译，日志和产物还是走 GitHub 界面。

好处是：不用把源码和产物搬来搬去，且没有 6 小时限制。
