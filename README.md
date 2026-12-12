# orbitui · 系统底座（LineageOS for MIX 2S）

用 GitHub Actions 给 MIX 2S（polaris）编 LineageOS 22.2 的流水线。
不需要本地有编译环境，也不需要懂 Android 构建。

## 你需要做什么（总共 5 步）

1. 注册/登录 GitHub
2. 新建一个**公开**仓库（public，公开仓库跑 Actions 不扣分钟数）
3. 把这个文件夹里的东西原样传上去（网页上传就行，不用命令行）
4. 点仓库顶部的 **Actions** → 左边选 `Build LineageOS` → 右边 **Run workflow**
5. 等 3–6 小时，进这次运行的页面，最下面 **Artifacts** 下载 `lineage-polaris` 压缩包

产物是一个卡刷包，丢进 rec 刷就行。

## 第一次会失败，这是正常的

原因是编译这台机器要 4–6 小时，GitHub 免费 runner 上限 6 小时，还要下载几十 GB 源码。
所以第一次只编 `systemimage`（小、快、失败点清楚）。流程里已经拆好两个任务：

- `systemimage`：先跑这个，几十分钟，通了说明工具链没问题
- `bacon`：完整卡刷包，跑通后才用

## 目录

```
.github/workflows/build.yml   GitHub Actions 流水线
docs/                         后续要加的文档、补丁说明
```

## 以后怎么加自己的功能

改 `docs/` 里记录的补丁，或者在这里加 `patches/` 目录，统一在 workflow 里 apply。
具体的等第一步跑通了再说。
