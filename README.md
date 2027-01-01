# JobsMacOSSwiftBaseConfigDemo

[![Bazel 支持](https://img.shields.io/badge/Bazel-%E6%94%AF%E6%8C%81-39843C?logo=bazel&logoColor=white)](#bazel) [![CocoaPods 支持](https://img.shields.io/badge/CocoaPods-%E6%94%AF%E6%8C%81-CC2735?logo=cocoapods&logoColor=white)](./Podfile) [![SwiftPM 单包](https://img.shields.io/badge/SwiftPM-%E5%8D%95%E5%8C%85-E85428?logo=swift&logoColor=white)](./JobsSwiftModules/README.md) [![Fastlane 本地任务](https://img.shields.io/badge/Fastlane-%E6%9C%AC%E5%9C%B0%E4%BB%BB%E5%8A%A1-00bcd4?logo=fastlane&logoColor=white)](./Scripts/fastlane/README.md)

[![Swift · AppKit](https://img.shields.io/badge/Swift-AppKit-cf4c22?logo=swift&logoColor=white)](./JobsMacOSSwiftBaseConfigDemo.xcodeproj/project.pbxproj) [![最低 MacOS 版本](https://img.shields.io/badge/MacOS-13%2B-333333?logo=apple&logoColor=white)](#workspace)

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、桌面实验](#jobs-toc-heading-2)
- [二、代码与独立复用](#jobs-toc-heading-3)
- [三、构建与验证](#jobs-toc-heading-4)
  - [3.1、CocoaPods 主工作区](#workspace)
  - [3.2、Bazel 独立构建](#bazel)
  - [3.3、Fastlane 与站点维护](#fastlane)
- [四、工程规模](#jobs-toc-heading-8)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：59（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<u>[**Swift**](https://www.swift.org/)</u> + [**AppKit**](https://developer.apple.com/documentation/appkit) 原生桌面靶场。先在工程根目录运行 `pod install --no-repo-update`，用 [**Xcode**](https://developer.apple.com/xcode/) 打开 [JobsMacOSSwiftBaseConfigDemo.xcworkspace](./JobsMacOSSwiftBaseConfigDemo.xcworkspace)，选择 `JobsMacOSSwift` 和 `My Mac`，按 `⌘R` 运行。

| 我想做什么 | 入口 |
| --- | --- |
| 调试主应用、修改界面和依赖 | [CocoaPods 主工作区](#workspace)，使用本仓五个组件 |
| 用 Bazel 直接编译、测试或生成独立 Xcode 工程 | [Bazel 构建](#bazel)，不要求安装 Pods |
| 只测试或复用一个模块 | [JobsSwiftModules](./JobsSwiftModules/README.md) 中的 SwiftPM 包 |
| 本地检查、构建和归档 | [Fastlane 任务](#fastlane)，应用构建使用主工作区 |

[项目官网](https://jobskits.github.io/JobsMacOSSwiftBaseConfigDemo/) · [JobsSwiftModules 组件官网](https://jobskits.github.io/JobsMacOSSwiftBaseConfigDemo/JobsSwiftModules/) · [本地首页](./.官网/index.html) · [本地组件目录](./JobsSwiftModules/.官网/index.html) · [AI 工作规约](./AGENTS.md)

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、桌面实验 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

点击左栏或按 `⌘1` 到 `⌘5` 切换。应用只操作自己的主窗口和用户主动选择的内容。

| 快捷键 | 入口 | 试一试 | 边界 |
| --- | --- | --- | --- |
| ⌘1 | [窗口布局](./JobsSwiftModules/JobsMacWindow/README.md) | 依次点靠左、靠右和还原，观察示意图与实际尺寸。置顶按钮可再次取消 | 半屏宽度不足时保留最小窗宽并贴边，快照保留到还原或关窗 |
| ⌘2 | [文件面板](./JobsSwiftModules/JobsMacFiles/README.md) | 选择文件查看属性，在 Finder 定位。编辑下方草稿，另存 UTF-8 文本 | 选文件不加载正文。确认覆盖才会替换已有文件。取消保留上次选择 |
| ⌘3 | [剪贴板](./JobsSwiftModules/JobsMacPasteboard/README.md) | 读取文本或写入非空草稿，清空输入仅改本页 | 写入会覆盖系统剪贴板。无文本时保留输入，退出不留历史 |
| ⌘4 | [菜单栏](./JobsSwiftModules/JobsMacStatusItem/README.md) | 添加图标、最小化，再从图标菜单显示主窗或移除图标 | 初始关闭。关闭主窗口时退出应用并释放图标 |
| ⌘5 | [跨端交互](./JobsMacOSSwiftBaseConfigDemo/业务逻辑/界面/JobsBridgePage/JobsBridgePage.swift) | 在[随包网页](./JobsMacOSSwiftBaseConfigDemo/其他/Resources/JobsBridgeDemo.html)体验 Unity、Web 和 Flutter 消息往返 | 默认离线，连接时才访问指定地址 |

选择 Web，点「发送 +1」，检查宿主回执。切到 Unity 或 Flutter 时，默认先在本地演练。要加载真实引擎，使用支持 `jobs.v1` 消息的 Unity WebGL 或 Flutter Web 构建页。两个示例工程位于 JobsBaseConfig 的 `.Scripts/BridgeDemo/`。构建后在父仓根目录运行 `node .Scripts/BridgeDemo/serve.mjs`，再点「连接」。默认端口分别为 `8766` 和 `8767`。回环地址指当前设备，跨设备调试请填入可访问的 HTTPS 地址。

连接成功后，网页发出 `increment`，引擎以相同编号返回 `result`。网页再通过 `jobsBridge` 通知宿主，宿主校验消息并通过 `jobsHostAck` 返回编号及会话累计次数。切换引擎断开当前连接，退出实验清除计数。

右上角的[偏好条](./JobsSwiftModules/JobsMacPreferences/README.md)提供白天、黑夜、跟随系统和液态玻璃。支持简体中文、繁体中文、藏文、英文、日文、法文、西班牙文、德文、俄文、韩文及跟随系统。两项均默认跟随系统。玻璃使用系统材质，启用减少透明度或高对比度时回退。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、代码与独立复用 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

`JobsAppDelegate` 管理主窗口，`JobsLabView` 使用原生控件和手动布局，按按钮实际宽度换行。

[应用入口](./JobsMacOSSwiftBaseConfigDemo/启动入口/JobsAppDelegate/JobsAppDelegate.swift) → [主界面](./JobsMacOSSwiftBaseConfigDemo/业务逻辑/界面/JobsLabView/JobsLabView.swift) → [状态与路由](./JobsMacOSSwiftBaseConfigDemo/业务逻辑/模型/JobsLabModel/JobsLabModel.swift) → [动作分发](./JobsMacOSSwiftBaseConfigDemo/业务逻辑/模型/JobsLabModel+Actions/JobsLabModel+Actions.swift) → [本项目 JobsSwiftModules](./JobsSwiftModules/README.md)

工程根目录下的 [JobsMacOSSwiftBaseConfigDemo](./JobsMacOSSwiftBaseConfigDemo/) 存放应用代码。`启动入口/` 管理应用生命周期，`业务逻辑/` 包含界面与模型，`其他/Resources/` 存放图标和语言资源。`JobsSwiftModules/` 与应用源码同级。

每个本地包有自己的 `Package.swift`、同名 `.podspec`、公开接口和测试。需要复用时只复制目标包，再从新工程添加本地包依赖。本工程与其他靶场没有共享目录、自动同步脚本或相对路径依赖。新增实验先验证模块，再接入本工程侧栏、动作和[界面词条](./JobsMacOSSwiftBaseConfigDemo/其他/Resources/LabStrings.json)，最后同步[资产盘点](./.项目相关报告/桌面资产盘点.md)。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、构建与验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

### 3.1、<span id="workspace">CocoaPods 主工作区</span>

最低系统为 [**MacOS**](https://www.apple.com/macos/) 13。使用完整 Xcode 和 [**CocoaPods**](https://cocoapods.org/)。在本仓根目录执行以下命令。

```zsh
pod install --no-repo-update
open JobsMacOSSwiftBaseConfigDemo.xcworkspace
```

[Podfile](./Podfile) 直接集成[原应用工程](./JobsMacOSSwiftBaseConfigDemo.xcodeproj)，管理平台、目标、工作区和安装钩子。[Podfile.deps](./Podfile.deps) 的 `byJobs` 逐个声明五个本地 Pod 及其 `Stability` 测试。[Podfile.lock](./Podfile.lock) 记录解析结果。安装后始终打开同一个工作区，工程文件和锁文件随仓维护，`Pods/` 由本机生成。详见[安装与测试](./Scripts/ScriptsByPods/README.md)。

[本地验证](./Scripts/ScriptsByDevTools/验证.command/README.md)使用支持 Swift 5.9 清单的 [**Swift Package Manager**](https://www.swift.org/package-manager/) 逐包执行测试，再从主工作区临时构建 Release 并核验签名。主应用只通过 CocoaPods 链接组件。

```zsh
./Scripts/ScriptsByDevTools/验证.command/验证.command --yes
```

验证脚本不覆盖本机交付包。需要保留成品时，执行以下命令，结果在 `build/Release/JobsMacOSSwift.app`。

```zsh
xcodebuild -workspace "JobsMacOSSwiftBaseConfigDemo.xcworkspace" \
  -scheme JobsMacOSSwift -configuration Release \
  -destination 'generic/platform=macOS' -derivedDataPath .build/Release \
  SYMROOT="$PWD/build" build
```

本地临时签名，无公证。复制整个 `.app` 即可在本机使用，退出后可替换或移走。主题与语言属于 `com.jobskits.JobsMacOSSwift` 偏好域。清除偏好前可先在两个菜单选择跟随系统。另存的文件独立于应用。

### 3.2、<span id="bazel">Bazel 独立构建</span>

[**Bazel**](https://bazel.build/) 直接编译同一套应用源码、五个模块和资源。首次执行需要联网、完整 Xcode、系统 Ruby 与 curl。[bazelw](./bazelw) 按 [.bazelversion](./.bazelversion) 下载 Bazel 8.5.0，校验 SHA-256 后缓存。应用与组件的构建规则分别见 [BUILD.bazel](./BUILD.bazel) 和 [JobsSwiftModules/BUILD.bazel](./JobsSwiftModules/BUILD.bazel)。

在 Finder 双击 [build-macos.command](./build-macos.command) 后按回车，默认构建原生应用。终端在工程根目录任选一行运行。`--yes` 跳过交互确认。参数、日志和缓存位置见[启动器说明](./Scripts/【MacOS】🚀Bazel一键构建.command/README.md)。

| 目标 | 启动器 | 等效 Bazel 命令 |
| --- | --- | --- |
| 构建应用 | `./build-macos.command --native --yes` | `./bazelw build //:app` |
| 执行组件测试 | `./build-macos.command --test --yes` | `./bazelw test //:tests` |
| 构建成功后再测试 | `./build-macos.command --verify --yes` | `./bazelw build //:app && ./bazelw test //:tests` |
| 生成独立 Xcode 工程 | `./build-macos.command --xcodeproj --yes` | `./bazelw run //:xcodeproj` |

构建日志给出 `JobsMacOSSwiftBazel.zip` 的路径。解压得到 `JobsMacOSSwiftBazel.app`，使用独立标识 `com.jobskits.JobsMacOSSwiftBazel`。需要在 Xcode 中调试 Bazel 目标时，执行生成命令，在根目录打开 `JobsMacOSSwiftBazel.xcodeproj`，选择 `JobsMacOSSwiftBazel` 和 `My Mac`。修改构建规则或增删源文件后重新生成。生成工程留在本机，主工作区不变。

### 3.3、<span id="fastlane">Fastlane 与站点维护</span>

安装 [**Fastlane**](https://fastlane.tools/) 后，双击[本地任务入口](./Scripts/fastlane/【MacOS】🚀Fastlane.command/【MacOS】🚀Fastlane.command)或在根目录执行以下命令。

```zsh
launcher='./Scripts/fastlane/【MacOS】🚀Fastlane.command/【MacOS】🚀Fastlane.command'
"$launcher" --run check
"$launcher" --run test
"$launcher" --run build
```

[六项任务](./Scripts/fastlane/README.md)还支持 `version`、`release` 和 `archive`。归档和应用写入本地，命令不负责上传。参见[脚本目录](./Scripts/README.md)。

本仓在 `main` 分支维护 [项目站](./.官网/README.md) 与 [组件站](./JobsSwiftModules/.官网/index.html)。[Pages 工作流](./.github/workflows/website-pages.yml) 校验并发布两个站点。文档目录的本地编辑和提交说明见[过滤器](./.jobs-markdown-toc/README.md)。

## <span id="jobs-toc-heading-8" data-jobs-toc="v2">四、工程规模 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

2026-12-31 按 `JobsMacOSSwiftBaseConfigDemo/` 和 `JobsSwiftModules/` 实际文件清点，含 18 个应用及模块源码文件（`.swift`、`.h`、`.m`，排除包清单、测试及缓存），6 个测试源文件，5 个本地包，0 个第三方运行时依赖。按侧栏可选择的路由计 4 页，系统面板与下拉菜单不另计。无服务端接口。核验环境为 Xcode 27.3、Swift 6.4.4、MacOS 27.3.1。详见[实测范围](./.项目相关报告/桌面资产盘点.md)。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
