# JobsMacOSSwift 的 JobsSwiftModules

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、可复用模块](#jobs-toc-heading-2)
- [二、接入和测试](#jobs-toc-heading-3)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：20（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

仅供 `JobsMacOSSwiftBaseConfigDemo` 从工程内相对路径解析。修改这里的代码只改变本项目。

[组件官网](https://jobskits.github.io/JobsMacOSSwiftBaseConfigDemo/JobsSwiftModules/) · [本地组件目录](./.官网/index.html) · [工程首页](../.官网/index.html) · [宿主说明](../README.md)

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、可复用模块 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- [JobsMacWindow](./JobsMacWindow/README.md) · 窗口布局 · Swift
- [JobsMacFiles](./JobsMacFiles/README.md) · 文件面板 · Swift
- [JobsMacPasteboard](./JobsMacPasteboard/README.md) · 文本剪贴板 · Swift
- [JobsMacStatusItem](./JobsMacStatusItem/README.md) · 系统菜单栏 · Swift
- [JobsMacPreferences](./JobsMacPreferences/README.md) · 桌面偏好 · Swift

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、接入和测试 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

[主工作区](../JobsMacOSSwiftBaseConfigDemo.xcworkspace)由 [**CocoaPods**](https://cocoapods.org/) 直接集成原应用工程。[Podfile.deps](../Podfile.deps) 逐项引用各包的同名 `.podspec`。在仓库根目录按[安装与构建说明](../Scripts/ScriptsByPods/README.md)操作，主应用无需再添加本地 SwiftPM 产品。

复用到其他项目时，复制目标包的完整目录，在 [**Xcode**](https://developer.apple.com/xcode/) 添加本地 SwiftPM 包并链接同名产品。同一目标内只链接一份实现。以下单包测试从 `JobsSwiftModules/` 目录执行。

```zsh
swift test --package-path JobsMacWindow
```

[Bazel](../README.md#bazel) 直接读取本目录的[模块清单](./modules.bzl)与[构建规则](./BUILD.bazel)。回到仓库根目录，按需编译一个组件、编译全部组件或运行整组测试。

```zsh
./bazelw build //JobsSwiftModules:JobsMacWindow
./bazelw build //JobsSwiftModules:all_modules
./bazelw test //:tests
```

模块内部不引用上层界面或同级工程。宿主的[动作分发](../JobsMacOSSwiftBaseConfigDemo/业务逻辑/模型/JobsLabModel+Actions/JobsLabModel+Actions.swift)展示窗口、面板、剪贴板与状态项的调用，偏好订阅见[状态模型](../JobsMacOSSwiftBaseConfigDemo/业务逻辑/模型/JobsLabModel/JobsLabModel.swift)。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
