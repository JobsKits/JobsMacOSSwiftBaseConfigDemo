# JobsMacOSSwiftBaseConfigDemo

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、桌面实验](#jobs-toc-heading-2)
- [二、代码与独立复用](#jobs-toc-heading-3)
- [三、构建与验证](#jobs-toc-heading-4)
  - [3.1、CocoaPods 接入](#jobs-toc-heading-5)
  - [3.2、Fastlane 与站点维护](#jobs-toc-heading-6)
- [四、工程规模](#jobs-toc-heading-7)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：39（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

<u>[**Swift**](https://www.swift.org/)</u> + [**AppKit**](https://developer.apple.com/documentation/appkit) 原生桌面靶场。用 [**Xcode**](https://developer.apple.com/xcode/) 打开 [JobsMacOSSwiftBaseConfigDemo.xcodeproj](./JobsMacOSSwiftBaseConfigDemo.xcodeproj) 或 [JobsMacOSSwiftBaseConfigDemo.xcworkspace](./JobsMacOSSwiftBaseConfigDemo.xcworkspace)，选择 `JobsMacOSSwift` 和 `My Mac`，按 `⌘R` 运行。按下方命令构建后，也可在本机打开 `build/Release/JobsMacOSSwift.app`。

[项目官网](https://jobskits.github.io/JobsMacOSSwiftBaseConfigDemo/) · [JobsModules 组件官网](https://jobskits.github.io/JobsMacOSSwiftBaseConfigDemo/JobsModules/) · [本地首页](./.官网/index.html) · [本地组件目录](./JobsModules/.官网/index.html) · [AI 工作规约](./AGENTS.md)

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、桌面实验 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

点击左栏或按 `⌘1` 到 `⌘4` 切换。应用只操作自己的主窗口和用户主动选择的内容。

| 快捷键 | 入口 | 试一试 | 边界 |
| --- | --- | --- | --- |
| ⌘1 | [窗口布局](./JobsModules/JobsMacWindow/README.md) | 依次点靠左、靠右和还原，观察示意图与实际尺寸。置顶按钮可再次取消 | 半屏宽度不足时保留最小窗宽并贴边，快照保留到还原或关窗 |
| ⌘2 | [文件面板](./JobsModules/JobsMacFiles/README.md) | 选择文件查看属性，在 Finder 定位。编辑下方草稿，另存 UTF-8 文本 | 选文件不加载正文。确认覆盖才会替换已有文件。取消保留上次选择 |
| ⌘3 | [剪贴板](./JobsModules/JobsMacPasteboard/README.md) | 读取文本或写入非空草稿，清空输入仅改本页 | 写入会覆盖系统剪贴板。无文本时保留输入，退出不留历史 |
| ⌘4 | [菜单栏](./JobsModules/JobsMacStatusItem/README.md) | 添加图标、最小化，再从图标菜单显示主窗或移除图标 | 初始关闭。关闭主窗口时退出应用并释放图标 |

右上角的[偏好条](./JobsModules/JobsMacPreferences/README.md)提供白天、黑夜、跟随系统和液态玻璃。支持简体中文、繁体中文、藏文、英文、日文、法文、西班牙文、德文、俄文、韩文及跟随系统。两项均默认跟随系统。玻璃使用系统材质，启用减少透明度或高对比度时回退。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、代码与独立复用 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

`JobsAppDelegate` 管理主窗口，`JobsLabView` 使用原生控件和手动布局，按按钮实际宽度换行。

[应用入口](./JobsMacOSSwiftBaseConfigDemo/启动入口/JobsAppDelegate/JobsAppDelegate.swift) → [主界面](./JobsMacOSSwiftBaseConfigDemo/业务逻辑/界面/JobsLabView/JobsLabView.swift) → [状态与路由](./JobsMacOSSwiftBaseConfigDemo/业务逻辑/模型/JobsLabModel/JobsLabModel.swift) → [动作分发](./JobsMacOSSwiftBaseConfigDemo/业务逻辑/模型/JobsLabModel+Actions/JobsLabModel+Actions.swift) → [本项目 JobsModules](./JobsModules/README.md)

工程根目录下的 [JobsMacOSSwiftBaseConfigDemo](./JobsMacOSSwiftBaseConfigDemo/) 存放应用代码。`启动入口/` 管理应用生命周期，`业务逻辑/` 包含界面与模型，`其他/Resources/` 存放图标和语言资源。`JobsModules/` 与应用源码同级。

每个本地包有自己的 `Package.swift`、公开接口和测试。需要复用时只复制目标包，再从新工程添加本地包依赖。本工程与其他靶场没有共享目录、自动同步脚本或相对路径依赖。新增实验先验证模块，再接入本工程侧栏、动作和[界面词条](./JobsMacOSSwiftBaseConfigDemo/其他/Resources/LabStrings.json)，最后同步[资产盘点](./.项目相关报告/桌面资产盘点.md)。

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、构建与验证 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

最低系统为 [**MacOS**](https://www.apple.com/macos/) 13。构建需要完整 Xcode 和支持 5.9 清单的 [**Swift Package Manager**](https://www.swift.org/package-manager/)。所有包随工程提供，无需安装第三方库。可在当前目录执行[本地验证](./Scripts/ScriptsByDevTools/验证.command/README.md)。

```shell
./Scripts/ScriptsByDevTools/验证.command/验证.command --yes
```

脚本逐包执行测试，临时构建 Release 并核验签名，不覆盖本机交付包。需要重新产出应用时，按下列命令构建，结果在 `build/Release/JobsMacOSSwift.app`。

```shell
xcodebuild -project "JobsMacOSSwiftBaseConfigDemo.xcodeproj" \
  -scheme JobsMacOSSwift -configuration Release \
  -destination 'platform=macOS' -derivedDataPath .build/Release \
  CONFIGURATION_BUILD_DIR="$PWD/build/Release" build
```

本地临时签名，无公证。复制整个 `.app` 即可在本机使用，退出后可替换或移走。主题与语言属于 `com.jobskits.JobsMacOSSwift` 偏好域。清除偏好前可先在两个菜单选择跟随系统。另存的文件独立于应用。

### <span id="jobs-toc-heading-5" data-jobs-toc="v2">3.1、CocoaPods 接入</span><!-- jobs-toc:heading-end -->

默认使用 SwiftPM。需要 [**CocoaPods**](https://cocoapods.org/) 时，在本仓根目录执行以下命令。两种方式使用本仓同一套源码与方案 `JobsMacOSSwift`，分别构建。

```zsh
pod install --no-repo-update
open JobsMacOSSwiftBaseConfigDemoPods.xcworkspace
```

[Podfile](./Podfile) 管理平台、目标、工作区和安装钩子，[Podfile.deps](./Podfile.deps) 的 `byJobs` 逐个声明五个本地 Pod 及其 `Stability` 测试。[Podfile.lock](./Podfile.lock) 记录解析结果。在原工程添加源码后重新安装。派生的 Pods 宿主、工作区和依赖目录无需提交。详见[安装与测试](./Scripts/ScriptsByPods/README.md)。

### <span id="jobs-toc-heading-6" data-jobs-toc="v2">3.2、Fastlane 与站点维护</span><!-- jobs-toc:heading-end -->

安装 [**Fastlane**](https://fastlane.tools/) 后，双击[本地任务入口](./Scripts/fastlane/【MacOS】🚀Fastlane.command/【MacOS】🚀Fastlane.command)或在根目录执行以下命令。

```zsh
launcher='./Scripts/fastlane/【MacOS】🚀Fastlane.command/【MacOS】🚀Fastlane.command'
"$launcher" --run check
"$launcher" --run test
"$launcher" --run build
```

[七项任务](./Scripts/fastlane/README.md)还支持 `version`、`release`、`archive` 和安装后的 `pods_build`。归档和应用写入本地，命令不负责上传。参见[脚本目录](./Scripts/README.md)。

本仓在 `main` 分支维护 [项目站](./.官网/README.md) 与 [组件站](./JobsModules/.官网/index.html)。[Pages 工作流](./.github/workflows/website-pages.yml) 校验并发布两个站点。文档目录的本地编辑和提交说明见[过滤器](./.jobs-markdown-toc/README.md)。

## <span id="jobs-toc-heading-7" data-jobs-toc="v2">四、工程规模 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

2026-12-31 按 `JobsMacOSSwiftBaseConfigDemo/` 和 `JobsModules/` 实际文件清点，含 18 个应用及模块源码文件（`.swift`、`.h`、`.m`，排除包清单、测试及缓存），6 个测试源文件，5 个本地包，0 个第三方运行时依赖。按侧栏可选择的路由计 4 页，系统面板与下拉菜单不另计。无服务端接口。核验环境为 Xcode 27.3、Swift 6.4.4、MacOS 27.3.1。详见[实测范围](./.项目相关报告/桌面资产盘点.md)。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
