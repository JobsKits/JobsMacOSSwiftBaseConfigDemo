# JobsMacOSSwiftBaseConfigDemo 项目级 AI 工作规约

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、仓库与源码边界](#jobs-toc-heading-2)
- [二、改动与同步](#jobs-toc-heading-3)
- [三、验证和发布](#jobs-toc-heading-4)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：21（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

本规约适用于本仓全部目录。先读[工程说明](./README.md)和[桌面资产盘点](./.项目相关报告/桌面资产盘点.md)，再按任务定位 Swift + AppKit 入口。最低系统为 MacOS 13，Xcode 方案为 `JobsMacOSSwift`。

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、仓库与源码边界 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

- 在本仓执行 `git status --short`、`git diff --name-status` 和 `git diff --cached --name-status`，核对未跟踪文件与原有变更。只改任务涉及的自维护文件。避免编辑第三方、`Pods/`、构建缓存和生成工程。
- 本仓可以单独克隆。保留同级的 [JobsMacOSSwiftBaseConfigDemo](./JobsMacOSSwiftBaseConfigDemo/)、[JobsSwiftModules](./JobsSwiftModules/README.md)、[Scripts](./Scripts/README.md) 和 Xcode 工程。JobsBaseConfig 系列沿用 iOS Swift 工程布局，跳过 `jobs-software-project` 及其附件。禁止引用父仓、相邻靶场、外部软链接或开发机绝对路径。
- [启动入口](./JobsMacOSSwiftBaseConfigDemo/启动入口/) 管理生命周期，[业务逻辑](./JobsMacOSSwiftBaseConfigDemo/业务逻辑/) 维护界面与动作，[资源](./JobsMacOSSwiftBaseConfigDemo/其他/Resources/) 集中管理图标和语言。`JobsAppDelegate` 负责窗口生命周期，`JobsLabView` 管理原生控件和布局。调整窗口或控件尺寸时，验证最小宽度和最长语言下的按钮换行。
- 文件面板只操作用户选择的内容。自动化使用临时文件和私有剪贴板。退出时清理菜单栏状态项，避免把机器路径、剪贴板内容或真实偏好写入日志和官网。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、改动与同步 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

| 改动 | 同步核对 |
| --- | --- |
| 路由、交互、快捷键、偏好或生命周期 | [工程官网](./.官网/index.html) 的演示、语言、说明和资产盘点。区分浏览器模拟与原生系统操作 |
| 公开 API、示例或测试 | 本仓模块的源码、测试、README、`Package.swift`、同名 podspec、[Bazel 模块清单](./JobsSwiftModules/modules.bzl)、宿主调用与[组件官网](./JobsSwiftModules/.官网/index.html) |
| 依赖与构建 | [Podfile](./Podfile) 管平台、目标和钩子。[Podfile.deps](./Podfile.deps) 只逐行列依赖组。在原工程修改源文件引用，核对 [Bazel 应用](./BUILD.bazel) 和[组件规则](./JobsSwiftModules/BUILD.bazel)。更新依赖后检查锁文件、Pods 目标与 [Fastlane](./Scripts/fastlane/README.md) |
| 文件或网站路径 | 更新相对链接、文档过滤清单、Git 属性和[站点导出](./.github/Pages/Build.mjs)。父站入口有变化时明确报告需要联动的路径 |

## <span id="jobs-toc-heading-4" data-jobs-toc="v2">三、验证和发布 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

1. 主应用使用 [JobsMacOSSwiftBaseConfigDemo.xcworkspace](./JobsMacOSSwiftBaseConfigDemo.xcworkspace)。首次检出或修改依赖后运行 `pod install --no-repo-update`，按[接入说明](./Scripts/ScriptsByPods/README.md)核对原工程和五个本地 Pod。禁止为 Pods 再派生宿主或工作区，同一组件只链接一次。
2. 单包用 `swift test --package-path JobsSwiftModules/JobsMacWindow`。完整回归运行 `./Scripts/ScriptsByDevTools/验证.command/验证.command --yes`，检查单包测试、主工作区 Release 和签名。[Fastlane 入口](./Scripts/fastlane/【MacOS】🚀Fastlane.command/【MacOS】🚀Fastlane.command) 的 `--run build` 验证 Debug，`--run archive` 验证归档。
3. [Bazel 构建](./README.md#bazel)独立验证同仓源码。修改应用、组件或构建规则后运行 `./build-macos.command --verify --yes`。增删源文件或调整目标后用 `./build-macos.command --xcodeproj --yes` 重新生成 `JobsMacOSSwiftBazel.xcodeproj`，不手改或提交生成工程。
4. 网站改动按[官网说明](./.官网/README.md)测试本地和导出页的双向跳转、桌面与窄屏、主题和语言。文档运行 `node .jobs-markdown-toc/MarkdownToc.mjs verify`。记录实测范围、失败和未验证项。
5. 只有取得明确授权后才提交、推送或发布。推送 `main` 会触发 [Pages](./.github/workflows/website-pages.yml)。核对同一提交的构建、部署和两个实际页面。子仓推送与父仓指针变更分别确认。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
