# JobsMacOSSwift · Bazel 一键构建

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、准备与执行](#jobs-toc-heading-2)
- [二、组件和结果](#jobs-toc-heading-3)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：24（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

[build-macos.command](../../build-macos.command) 指向本目录的[【MacOS】🚀Bazel一键构建.command](./【MacOS】🚀Bazel一键构建.command)。默认用 [**Bazel**](https://bazel.build/) 构建桌面应用及五个 [JobsSwiftModules](../../JobsSwiftModules/README.md) 组件，生成 `JobsMacOSSwiftBazel.zip`。日常开发仍打开 [JobsMacOSSwiftBaseConfigDemo.xcworkspace](../../JobsMacOSSwiftBaseConfigDemo.xcworkspace)。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、准备与执行 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

需要 [**MacOS**](https://www.apple.com/macos/)、完整的 [**Xcode**](https://developer.apple.com/xcode/)、系统 [**Ruby**](https://www.ruby-lang.org) 和 [**curl**](https://curl.se/)。[bazelw](../../bazelw) 读取 [.bazelversion](../../.bazelversion)，按本机架构下载并校验 Bazel 8.5.0 的 SHA-256。首次运行需要联网获取工具和依赖。此入口直接编译本仓源码，无需先安装本地 Pods。

双击入口，阅读说明后直接按回车，按 `Ctrl+C` 可取消。命令行从本仓根目录运行，每次选择一种模式。自动化运行时加 `--yes` 跳过确认。

```zsh
./build-macos.command --help
./build-macos.command --verify --yes
```

| 模式 | 实际命令 | 结果 |
| --- | --- | --- |
| 无参数或 `--native` | `./bazelw build //:app` | 生成包含 `JobsMacOSSwiftBazel.app` 的压缩包。实际路径见终端输出 |
| `--test` | `./bazelw test //:tests` | 执行五个组件的 XCTest，失败时在终端查看错误 |
| `--verify` | 先构建 `//:app`，再测试 `//:tests` | 构建失败即停止，成功后执行测试 |
| `--xcode` 或 `--xcodeproj` | `./bazelw run //:xcodeproj` | 按需生成或更新 `JobsMacOSSwiftBazel.xcodeproj`，方案为 `JobsMacOSSwiftBazel` |

仅在需要通过 Xcode 调试 Bazel 目标时使用 `--xcode`。重新生成会覆盖手工修改。请编辑[应用规则](../../BUILD.bazel)、[组件规则](../../JobsSwiftModules/BUILD.bazel)和[组件列表](../../JobsSwiftModules/modules.bzl)。常规构建和测试无需生成工程。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、组件和结果 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

在工程根目录可以单独检查一个组件，或构建全部组件。直接调用 `bazelw` 时命令立即执行。

```zsh
./bazelw build //JobsSwiftModules:JobsMacWindow
./bazelw build //JobsSwiftModules:all_modules
```

- 应用最低支持 MacOS 13，标识符为 `com.jobskits.JobsMacOSSwiftBazel`。此入口不会自动打开应用、上传软件或修改原工作区。
- 工具缓存在用户资源库的 `Caches/JobsBazel/`，构建缓存按 [.bazelrc](../../.bazelrc) 写入工程根的 `.jobs-bazel-cache/`。脚本保留现有的 `build/`。
- 通过一键脚本执行时，终端显示系统临时目录中的 `build-macos.*` 日志路径。日志记录执行阶段和退出码，完整编译输出留在终端。
- 参数冲突或非交互运行缺少 `--yes` 时返回 `2`。如果工具链检查失败，先确认已选中完整的 Xcode 并能使用 MacOS SDK。构建与测试失败时保留对应命令的退出码。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
