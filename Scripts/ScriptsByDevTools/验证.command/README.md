# `JobsMacOSSwift` 本地验证

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、运行方式](#jobs-toc-heading-2)
- [二、检查项与结果](#jobs-toc-heading-3)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：18（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

[验证.command](./验证.command) 在 [**MacOS**](https://www.apple.com/macos/) 上逐包跑测试，构建 `JobsMacOSSwift.app` 并核验本机签名。只使用当前工程，不需要相邻仓库。脚本不安装工具、不切换开发者目录，也不启动示例 App。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、运行方式 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

使用系统 [**zsh**](https://zsh.sourceforge.io/)、完整的 [**Xcode**](https://developer.apple.com/xcode/) 及其 <u>[**Swift**](https://www.swift.org/)</u> 工具链和系统 `codesign`。请在可用的桌面会话中运行，部分控件测试需要显示器。首次运行或依赖变更后先[安装本地依赖](../../ScriptsByPods/README.md)。从当前目录可执行 `(cd ../../.. && pod install --no-repo-update)`。

- 双击脚本或在本目录执行 `./验证.command`，读完提示后直接按回车。输入空格或文字会重新等待。按 `Ctrl+C` 或结束输入可取消。
- `./验证.command --help` 只显示说明。自动化显式传入 `--yes` 执行完整验证。无交互终端且未提供参数会安全退出。

```shell
./验证.command --yes
```

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、检查项与结果 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 检查项 | 范围与判定 |
| --- | --- |
| 工作区 | 检查原工程、工作区、两份依赖清单和已安装的 Pods 工程，对比 `Podfile.lock` 和 `Pods/Manifest.lock`。缺少依赖或锁文件不一致会在编译前停止 |
| 包测试 | 检查 [JobsSwiftModules](../../../JobsSwiftModules/) 中 `JobsMacFiles`、`JobsMacPasteboard`、`JobsMacPreferences`、`JobsMacStatusItem` 和 `JobsMacWindow` 的清单，按一级目录逐包执行 `swift test`。后续增加的同层独立包也会执行 |
| 应用构建 | 从 [JobsMacOSSwiftBaseConfigDemo.xcworkspace](../../../JobsMacOSSwiftBaseConfigDemo.xcworkspace) 选择 `JobsMacOSSwift` 方案运行 `xcodebuild`，使用 `Release` 配置和本机临时签名 |
| 产物 | 核对新构建的 `JobsMacOSSwift.app`、包内同名可执行文件、`codesign --verify --deep --strict` 和 `Signature=adhoc`。本机签名不包含分发或公证验证 |

确认后在系统临时目录创建独立的 `JobsMacOSSwift.verify.*` 日志，保存命令输出。测试缓存、`DerivedData` 及验证用 App 位于本轮 `JobsMacOSSwift.build.*` 目录，退出时核对目录身份并清理。脚本不改动 `build/Release/` 中已有的应用。

验证通过返回 `0`。失败时从终端末尾找到阶段、退出码及日志路径。参数错误返回 `64`，锁文件不一致、产物或签名类型不符返回 `65`，工程或清单缺失返回 `66`，缺少命令返回 `69`，临时文件异常返回 `74`。测试、构建或验签命令失败会立即停止并保留原始退出码。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
