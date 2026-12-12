# patches/

对上游仓库的小改动，以 `.patch` 形式存放，编译前由脚本 `git apply` 打上。

```
patches/
├── frameworks_base/
│   └── 0001-xxx.patch
└── packages_apps_Settings/
    └── 0001-xxx.patch
```

规则：

- 目录名 = 上游仓库的路径（`frameworks/base` → `frameworks_base`）
- 文件名用 `0001-描述.patch` 递增编号
- 每个补丁只做一件事，别混装
- 上游合并了你的改动后，删掉对应补丁

生成方式：

```bash
cd <源码目录>/frameworks/base
git format-patch -1 HEAD --output-directory ~/patches/frameworks_base
```
