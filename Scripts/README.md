# JobsMacOSSwift 工程脚本

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、开发验证和依赖](#jobs-toc-heading-2)
- [二、批量任务](#jobs-toc-heading-3)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：16（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

在本仓根目录执行下列命令。桌面构建需要 [**MacOS**](https://www.apple.com/macos/) 和完整 [**Xcode**](https://developer.apple.com/xcode/)。日常开发打开 [JobsMacOSSwiftBaseConfigDemo.xcworkspace](../JobsMacOSSwiftBaseConfigDemo.xcworkspace)，选择 `JobsMacOSSwift` 和 `My Mac`。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、开发验证和依赖 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- [本地依赖](./ScriptsByPods/README.md) 由 [**CocoaPods**](https://cocoapods.org/) 直接集成到原工程。首次运行或依赖变更后执行 `pod install --no-repo-update`，核对 [Podfile.lock](../Podfile.lock)。[Podfile](../Podfile) 管工程配置，[Podfile.deps](../Podfile.deps) 管本地依赖。
- [本地验证](./ScriptsByDevTools/验证.command/README.md) 逐包运行 SwiftPM 测试，临时构建 Release 并核对签名。双击会先显示说明并等待确认，命令行传 `--yes` 直接运行。临时构建退出时清理，终端显示日志位置。
- [Bazel 一键构建](./【MacOS】🚀Bazel一键构建.command/README.md) 使用本仓构建规则，独立编译并打包应用。从根目录运行 `./build-macos.command --verify --yes` 可构建后测试。首次运行需要联网。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、批量任务 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

[Fastlane 说明](./fastlane/README.md) 列出环境、命令与输出。安装本地依赖后再运行 `check` 和应用构建任务。双击 [MacOS 入口](./fastlane/【MacOS】🚀Fastlane.command/【MacOS】🚀Fastlane.command) 选择任务，或传 `--run` 直接执行。示例按顺序检查工具链、读取版本、测试和构建 Debug。

```zsh
launcher='./Scripts/fastlane/【MacOS】🚀Fastlane.command/【MacOS】🚀Fastlane.command'
"$launcher" --run check
"$launcher" --run version
"$launcher" --run test
"$launcher" --run build
```

`build`、`release` 和 `archive` 共用工程工作区，分别生成 Debug 应用、本地签名的 Release 应用和归档。结果在 `Scripts/fastlane/artifacts/`。以上操作不上传应用。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
