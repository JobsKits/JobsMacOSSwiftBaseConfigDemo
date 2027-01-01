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

[**CocoaPods**](https://cocoapods.org/) 把本仓 [JobsSwiftModules](../../JobsSwiftModules/README.md) 的五个本地包直接接入[原工程](../../JobsMacOSSwiftBaseConfigDemo.xcodeproj)。开发和运行统一打开 [JobsMacOSSwiftBaseConfigDemo.xcworkspace](../../JobsMacOSSwiftBaseConfigDemo.xcworkspace)。最低系统为 [**MacOS**](https://www.apple.com/macos/) 13。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、安装和运行 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

在工程根目录执行以下命令。使用完整的 [**Xcode**](https://developer.apple.com/xcode/) 和 CocoaPods。本机验收版本为 1.17.0。

```shell
pod install --no-repo-update
open JobsMacOSSwiftBaseConfigDemo.xcworkspace
```

选择 `JobsMacOSSwift` 和 `My Mac`，按 `⌘R`。导航器中可以查看应用及 `Pods` 依赖。各包保留 [**Swift Package Manager**](https://www.swift.org/package-manager/) 清单，供单包测试或其他工程引用。当前应用已用本地 Pod 链接这些模块，勿再将同名包加入应用目标。

```shell
xcodebuild -workspace JobsMacOSSwiftBaseConfigDemo.xcworkspace \
  -scheme JobsMacOSSwift -configuration Release -destination 'platform=macOS' build
xcodebuild -workspace JobsMacOSSwiftBaseConfigDemo.xcworkspace \
  -scheme JobsMacWindow -destination 'platform=macOS' test
```

第二条命令使用本地 Pod 的 `Stability` 测试。其余模块将 `JobsMacWindow` 换为对应包名。仅运行一个包的 SwiftPM 测试可执行 `swift test --package-path JobsSwiftModules/JobsMacWindow`。完整回归见[本地验证](../ScriptsByDevTools/验证.command/README.md)。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、依赖和安装时机 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- [Podfile.deps](../../Podfile.deps) 仅定义 `byJobs` 依赖组，每个本地 Pod 单列路径和测试。各包的同名 `.podspec` 从本包 `Sources/` 读取实现，从 `Tests/` 读取测试。版本解析结果见 [Podfile.lock](../../Podfile.lock)。首次运行 CocoaPods 可能需要初始化本机 Specs 索引。
- [Podfile](../../Podfile) 定义平台、原工程、目标、静态框架及同名工作区。修改依赖后重新安装，检查并保留工程配置与锁文件。需要严格复现已锁定的依赖时使用 `pod install --deployment --no-repo-update`。自动生成的 `Pods/` 留在本机。
- `pod install` 或 `pod update` 集成结束后，`post_integrate` 同步在 Pods 工程根组挂载两个 Ruby 文件。它只维护文件引用，检查根对象、唯一性、实际路径和构建阶段。显示调整失败时尝试恢复原工程并在终端告警。依赖解析和构建失败需检查终端输出，禁止手工编辑生成的依赖工程。
- CocoaPods 1.17.0 会规范化路径中的全角括号。若能看到 Podfile 却报告缺少文件，检查上层目录是否有 `（ ）`，可改用半角括号。中文与空格路径可用。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
