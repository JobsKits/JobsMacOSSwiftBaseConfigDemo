# JobsMacOSSwift 本地 Pods

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、安装和运行](#jobs-toc-heading-2)
- [二、依赖和安装时机](#jobs-toc-heading-3)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：19（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

[**CocoaPods**](https://cocoapods.org/) 和 [**Swift Package Manager**](https://www.swift.org/package-manager/) 共用本工程的 [JobsModules](../../JobsModules/README.md) 和宿主源码。两条构建路径可独立运行。最低系统为 [**MacOS**](https://www.apple.com/macos/) 13。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、安装和运行 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

在工程根目录执行以下命令。使用完整的 [**Xcode**](https://developer.apple.com/xcode/) 和 CocoaPods。本机验收版本为 1.17.0。

```shell
pod install --no-repo-update
open JobsMacOSSwiftBaseConfigDemoPods.xcworkspace
```

选择 `JobsMacOSSwift` 和 `My Mac`，按 `⌘R`。若只用 SwiftPM，直接打开原来的 [JobsMacOSSwiftBaseConfigDemo.xcodeproj](../../JobsMacOSSwiftBaseConfigDemo.xcodeproj)。同一目标只用一种方式链接同名包。

```shell
xcodebuild -workspace JobsMacOSSwiftBaseConfigDemoPods.xcworkspace \
  -scheme JobsMacOSSwift -configuration Release -destination 'platform=macOS' build
xcodebuild -workspace JobsMacOSSwiftBaseConfigDemoPods.xcworkspace \
  -scheme JobsMacWindow -destination 'platform=macOS' test
```

第二条命令使用本地 Pod 的 `Stability` 测试。其余模块将 `JobsMacWindow` 换为对应包名。SwiftPM 的独立测试另见[本地验证](../ScriptsByDevTools/验证.command/README.md)。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、依赖和安装时机 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- [Podfile.deps](../../Podfile.deps) 仅定义 `byJobs` 依赖组，每个本地 Pod 单列路径和测试。各包的同名 `.podspec` 从本包 `Sources/` 读取实现，从 `Tests/` 读取测试。版本解析结果见 [Podfile.lock](../../Podfile.lock)。首次运行 CocoaPods 可能需要初始化本机 Specs 索引。
- [Podfile](../../Podfile) 定义平台、目标、静态框架和工作区。读取时从主工程派生 `JobsMacOSSwiftBaseConfigDemoPods.xcodeproj`，移除副本中的 JobsModules 包引用和链接项。输入未变化时复用副本。请在原工程调整文件和编译设置，修改后重新安装。派生工程和 `Pods/` 由工具维护，不提交。
- `pod install` 或 `pod update` 集成结束后，`post_integrate` 同步在 Pods 工程根组挂载两个 Ruby 文件。它只维护文件引用，检查根对象、唯一性、实际路径和构建阶段。显示调整失败时尝试恢复原工程并在终端告警。派生工程同名冲突、依赖解析和构建失败需检查终端输出，禁止手工编辑生成的依赖工程。
- CocoaPods 1.17.0 会规范化路径中的全角括号。若能看到 Podfile 却报告缺少文件，检查上层目录是否有 `（ ）`，可改用半角括号。中文与空格路径可用。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
