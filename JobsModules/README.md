# JobsMacOSSwift 的 JobsModules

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

> 当前总行数：16（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

仅供 `JobsMacOSSwiftBaseConfigDemo` 从工程内相对路径解析。修改这里的代码只改变本项目。

[组件官网](https://jobskits.github.io/JobsMacOSSwiftBaseConfigDemo/JobsModules/) · [本地组件目录](./.官网/index.html) · [工程首页](../.官网/index.html) · [宿主说明](../README.md)

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、可复用模块 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- [JobsMacWindow](./JobsMacWindow/README.md) · 窗口布局 · Swift
- [JobsMacFiles](./JobsMacFiles/README.md) · 文件面板 · Swift
- [JobsMacPasteboard](./JobsMacPasteboard/README.md) · 文本剪贴板 · Swift
- [JobsMacStatusItem](./JobsMacStatusItem/README.md) · 系统菜单栏 · Swift
- [JobsMacPreferences](./JobsMacPreferences/README.md) · 桌面偏好 · Swift

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、接入和测试 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

[**CocoaPods**](https://cocoapods.org/) 使用各包根目录的同名 `.podspec`，由 [Podfile.deps](../Podfile.deps) 逐项引用。按[安装与构建说明](../Scripts/ScriptsByPods/README.md)运行，也可按下方方式通过 SwiftPM 接入。同一个目标内只链接一份实现。

复制所需包的完整文件夹，在 [**Xcode**](https://developer.apple.com/xcode/) 添加本地包，将同名产品链接到宿主。各包可分别测试。示例从当前目录执行。

```shell
swift test --package-path JobsMacWindow
```

模块内部不引用上层界面或同级工程。宿主的[动作分发](../JobsMacOSSwiftBaseConfigDemo/业务逻辑/模型/JobsLabModel+Actions/JobsLabModel+Actions.swift)展示窗口、面板、剪贴板与状态项的调用，偏好订阅见[状态模型](../JobsMacOSSwiftBaseConfigDemo/业务逻辑/模型/JobsLabModel/JobsLabModel.swift)。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
