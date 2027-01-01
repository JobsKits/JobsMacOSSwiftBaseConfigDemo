# JobsMacFiles

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、本地调用](#jobs-toc-heading-2)
- [二、单包验证](#jobs-toc-heading-3)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：13（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

文件面板 · 以当前窗口展示单文件选择或纯文本保存面板。取消时结果为空，文件错误单独传递。`info` 读取名称、大小和修改时间，`reveal` 在 Finder 定位。导出按 UTF-8 原子写入用户确认的路径。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、本地调用 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

[主工作区](../../JobsMacOSSwiftBaseConfigDemo.xcworkspace)通过 [Podfile.deps](../../Podfile.deps) 接入本组件。[公开实现](./Sources/JobsMacFiles/)随包提供。示例在主线程的宿主动作中调用。涉及 `window` 时传入当前窗口，异步或抛错示例在 `async throws` 环境调用。

```swift
import JobsMacFiles

if let file = try await JobsMacFiles.chooseFile(in: window) {
    try JobsMacFiles.reveal(file.url)
}
```

在其他工程复用时，可通过 [**CocoaPods**](https://cocoapods.org/) 读取 [JobsMacFiles.podspec](./JobsMacFiles.podspec)，按相同目录布局声明 `pod 'JobsMacFiles', :path => 'JobsSwiftModules/JobsMacFiles'`。也可通过 [Package.swift](./Package.swift) 引入同名 SwiftPM 产品。每个目标选用一种方式，参见[本地安装和测试](../../Scripts/ScriptsByPods/README.md)。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、单包验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

在本目录执行 `swift test`，查看[测试源码](./Tests/)。用 [Bazel](../../README.md#bazel) 单独编译本模块时，在仓库根目录运行 `./bazelw build //JobsSwiftModules:JobsMacFiles`。测试与宿主手动操作的覆盖范围见[资产盘点](../../.项目相关报告/桌面资产盘点.md)。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
