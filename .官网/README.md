# JobsMacOSSwift 工程官网

![Jobs出品，必属精品](https://picsum.photos/1500/400)

<!-- jobs-toc:start -->
<!-- jobs-toc:source {"v":2,"token":"[toc]"} -->
<details>
<summary>📚 目录（点击展开 / 收起）</summary>

- [🔥 前言](#%E5%89%8D%E8%A8%80)
- [一、本地预览](#jobs-toc-heading-2)
- [二、导出与部署](#jobs-toc-heading-3)

</details>
<!-- jobs-toc:end -->

---

## 🔥 <span id="前言">前言</span>

> 当前总行数：15（有效行，不计空行、以 # 开头的行和代码围栏行，代码正文计入）

[项目官网](https://jobskits.github.io/JobsMacOSSwiftBaseConfigDemo/) · [组件官网](https://jobskits.github.io/JobsMacOSSwiftBaseConfigDemo/JobsSwiftModules/) · [本地首页](./index.html) · [本地组件目录](../JobsSwiftModules/.官网/index.html)

## <span id="jobs-toc-heading-2" data-jobs-toc="v2">一、本地预览 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

打开本目录的 `index.html` 体验 Swift + AppKit 版的窗口、文件、剪贴板、菜单栏和[跨端交互](./index.html#bridge)示例。浏览器演示与桌面应用分开运行。真实系统交互请用 [Xcode 运行本工程](../README.md)。选择组件入口进入本仓的 [JobsSwiftModules](../JobsSwiftModules/README.md)，核对模块名、公开 API 与依赖用法。

本地运行区的常规入口为 `JobsMacOSSwiftBaseConfigDemo.xcworkspace`。使用 [Bazel](../README.md#bazel) 时按需生成 `JobsMacOSSwiftBazel.xcodeproj`。组件站按选中模块展示包路径、Pod 声明和对应的 Bazel 构建命令。

## <span id="jobs-toc-heading-3" data-jobs-toc="v2">二、导出与部署 <a href="#前言" style="font-size:17px; color:green;"><b>🔼</b></a> <a href="#🔚" style="font-size:17px; color:green;"><b>🔽</b></a></span><!-- jobs-toc:heading-end -->

[跨端交互页](./Bridge.html)与[宿主网页](../JobsMacOSSwiftBaseConfigDemo/其他/Resources/JobsBridgeDemo.html)保持一致。浏览器由父页回复编号，原生应用由 WKWebView 回复。Unity 和 Flutter 只有连接对应构建后才运行引擎。

两个站点各自携带首页、脚本和样式。根目录执行以下命令，需已跟踪的站点文件、[Git 属性](../.gitattributes)、Git 和 Node.js 20 以上版本。目标目录必须不存在。

```zsh
node --check .官网/app.js
node --check JobsSwiftModules/.官网/app.js
node .github/Pages/Build.mjs build-site-preview
open build-site-preview/index.html
```

[导出脚本](../.github/Pages/Build.mjs) 仅读取 Git 索引中的七个公开文件。检查目标目录中的 `index.html` 和 `JobsSwiftModules/index.html`，逐项测试互跳、主题、语言和窄屏显示。未暂存的修改直接打开源码页检查。推送 `main` 或手动触发 [发布工作流](../.github/workflows/website-pages.yml) 后，核对该提交的 build、deploy 和两条线上地址。

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
