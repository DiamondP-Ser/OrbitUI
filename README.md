# OrbitUI · 系统底座

基于 LineageOS 的自有 Android 系统，目标是「零 GMS + 手表协同」。
当前阶段：给 MIX 2S（polaris）编出第一版可开机系统。

## 目录

```
manifest/orbitui.xml     机型清单（设备树 / 内核 / 驱动），换机型只改这里
patches/                 对上游的小改动，编译前 git apply
configs/                 品牌层：产品名、overlay、预装 App
scripts/build-local.sh   本地 / 服务器一键编译
docs/build-local.md      编译环境与步骤
docs/porting.md          别人怎么适配到自己的机型
.github/workflows/       GitHub Actions（免费 runner 空间不足，保留作自托管用）
```

## 编译

```bash
git clone git@github.com:DiamondP-Ser/OrbitUI.git
cd OrbitUI
./scripts/build-local.sh systemimage   # 先验证链路
./scripts/build-local.sh bacon         # 出完整卡刷包
```

硬件要求见 [docs/build-local.md](docs/build-local.md)：200GB+ 空闲磁盘、16GB+ 内存。

## 适配别的机型

见 [docs/porting.md](docs/porting.md)。核心只有三行清单要换。

## 关于源码

本仓库**不包含** Android 源码，只包含清单与脚本。
执行 `repo sync` 时才会从上游（LineageOS、TheMuppets）把源码拉到本地编译目录，拉下来的东西不进 git。
