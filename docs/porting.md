# 适配新机型

OrbitUI 的机型相关部分只有三样：设备树、内核、闭源驱动。其余（品牌、补丁、App）与机型无关。

## 1. 准备三样东西

| 内容 | 放哪 | 从哪来 |
| --- | --- | --- |
| 设备树 | `device/<厂商>/<代号>` | 上游 Lineage 有就 fork，没有就自己写 |
| 内核 | `kernel/<厂商>/<芯片>` | 设备树里会指明需要哪个 |
| 闭源驱动 | `vendor/<厂商>/<代号>` | 从官方固件提取，或社区的 TheMuppets 仓库 |

## 2. 改清单

复制 `manifest/orbitui.xml`，把三条 `<project>` 换掉，revision 改成对应分支。

## 3. 改设备树里的品牌位（如果有）

- `device.mk` / `<代号>.mk`：产品名、继承链
- `BoardConfig.mk`：分区、内核配置
- 如果设备树引用了 Orbitui 的 overlay，路径对不上要改

## 4. 验证顺序（别跳）

1. 能编译通过：`./scripts/build-local.sh systemimage`
2. 能开机亮屏
3. WiFi / 蓝牙
4. 相机 / 音频
5. 基带（SIM、数据）

每一步都失败在它自己的层面上，别把问题混在一起。

## 5. 常见坑

- 设备树 revision 和 Lineage 分支对不上（`lineage-22.2` 对 `lineage-22.2`）
- 内核仓库和芯片代号对不上（polaris 是 `sdm845`）
- 驱动仓库用了全量版（几十 GB），应该用机型专用版
