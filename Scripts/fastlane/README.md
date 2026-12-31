# JobsMacOSSwiftBaseConfigDemo · [**Fastlane**](https://fastlane.tools/)

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、本地任务](#commands)
- [二、依赖、签名与产物](#prepare)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：28（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

双击[【MacOS】🚀Fastlane.command](./【MacOS】🚀Fastlane.command/【MacOS】🚀Fastlane.command)，空回车继续。用 [**fzf**](https://formulae.brew.sh/formula/fzf) 的 ↑、↓ 选任务，回车执行，← 返回，Esc 或 Ctrl+C 取消。先选 `check` 检查工具链，再选 `build` 编译应用。[启动器说明](./【MacOS】🚀Fastlane.command/README.md) · [工程脚本](../README.md)

## 一、<span id="commands">本地任务</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

从当前目录运行。直接调用 Fastlane 时可用 `fastlane mac version`，任务名与菜单一致。

```shell
launcher='./【MacOS】🚀Fastlane.command/【MacOS】🚀Fastlane.command'
"$launcher" --list
"$launcher" --lanes
"$launcher" --run version
"$launcher" --run test
"$launcher" --run build
```

`--list` 查看[任务清单](./tasks.tsv)，`--lanes` 读取[Fastfile](./Fastfile)，`--version` 读取 Fastlane 自身版本。可将 `--run` 后的参数换成下表任一任务。每次只执行一项，失败时停止并返回错误码。

| 任务 | 结果 |
| --- | --- |
| `check` | 核对 [**Xcode**](https://developer.apple.com/xcode/)、macOS SDK、<u>[**Swift**](https://www.swift.org/)</u>、共享方案、Info.plist 及五个本地包的清单 |
| `version` | 读取 `JobsMacOSSwift` 目标的 Release 版本和构建号 |
| `test` | 遍历 [JobsModules](../../JobsModules/README.md) 下各一级包，分别执行 `swift test`。涉及桌面控件，请在有显示器的登录会话内运行 |
| `build` | 从 [SwiftPM 工程](../../JobsMacOSSwiftBaseConfigDemo.xcodeproj) 生成 Debug 版 `JobsMacOSSwift.app` |
| `release` | 从同一工程生成 Release 版 `JobsMacOSSwift.app` |
| `archive` | 使用 SwiftPM 生成本地 Release 归档 `JobsMacOSSwift.xcarchive` |
| `pods_build` | 校验锁文件与沙盒一致，通过已安装的 `JobsMacOSSwiftBaseConfigDemoPods.xcworkspace` 构建 Release 应用 |

## 二、<span id="prepare">依赖、签名与产物</span> <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a>

使用完整 Xcode。默认使用 PATH 中的 Fastlane，缺少时可用 [**Homebrew**](https://brew.sh/) 执行 `brew install fastlane fzf`。选用 [**Bundler**](https://bundler.io/) 时，在本目录依据 [Gemfile](./Gemfile) 与[锁文件](./Gemfile.lock) 执行 `bundle install`，以 `JOBS_FASTLANE_BUNDLE=1` 调用启动器。菜单支持独立检出，无需初始化或修改父仓。

仅 `pods_build` 依赖 [**CocoaPods**](https://cocoapods.org/)。请先按照[项目说明](../../README.md)准备 [Podfile](../../Podfile) 中的本地依赖，从本目录执行以下两行。依赖变化后重新安装，安装成功再执行构建。

```shell
(cd ../.. && pod install --no-repo-update) && \
    ./【MacOS】🚀Fastlane.command/【MacOS】🚀Fastlane.command --run pods_build
```

各构建任务在本目录 `artifacts/任务名-唯一后缀/` 中保留本次 `.xcresult` 及应用或归档，使用本机临时签名并核验签名完整性。不会覆盖工程根目录的 `build/`，不执行公证、上传或提审。相同依赖方式共用 `artifacts/DerivedData/` 的构建缓存，测试缓存使用 `artifacts/SwiftPM/`。同一工程内逐次执行，运行日志见启动器打印的系统临时路径。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
