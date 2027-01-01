//
//  JobsBridgePage.swift
//  JobsMacOSSwift
//
//  Created by Jobs on 2026年12月31日，星期四.
//

import AppKit
import WebKit

/// 只有随包主页可调用宿主。远端引擎在子帧内运行，不能直接操作原生通道。
@MainActor
final class JobsBridgePage: NSObject,
                            WKNavigationDelegate,
                            WKScriptMessageHandler {

    private weak var page: WKWebView?
    private let entry = Bundle.main.url(forResource: "JobsBridgeDemo",
                                        withExtension: "html")
    private var language = "en"
    private var received = 0

    func attach(to container: NSView) {
        let config = WKWebViewConfiguration()
        config.websiteDataStore = .nonPersistent()
        config.userContentController.add(self,
                                         name: "jobsBridge")
        let browser = WKWebView(frame: container.bounds,
                                configuration: config)
        browser.autoresizingMask = [.width, .height]
        browser.navigationDelegate = self
        browser.setAccessibilityIdentifier("lab.bridge")
        container.addSubview(browser)
        page = browser
        if let entry {
            browser.loadFileURL(entry,
                                allowingReadAccessTo: entry)
        } else {
            browser.loadHTMLString("<p>JobsBridgeDemo.html ?</p>",
                                   baseURL: nil)
        }
    }

    func detach() {
        page?.stopLoading()
        page?.navigationDelegate = nil
        page?.configuration.userContentController.removeScriptMessageHandler(forName: "jobsBridge")
        page?.removeFromSuperview()
        page = nil
    }

    func update(language: String) {
        self.language = language
        guard let page, let entry, page.url == entry else {
            return
        }
        let dark = page.effectiveAppearance.bestMatch(from: [.aqua, .darkAqua]) == .darkAqua
        page.callAsyncJavaScript("window.jobsAppearance?.(language, theme)",
                                 arguments: ["language": language, "theme": dark ? "dark" : "light"],
                                 in: nil,
                                 in: .page,
                                 completionHandler: nil)
    }

    func webView(
        _ webView: WKWebView,
        didFinish navigation: WKNavigation!
    ) {
        update(language: language)
    }

    func webView(
        _ webView: WKWebView,
        decidePolicyFor action: WKNavigationAction,
        decisionHandler: @escaping (WKNavigationActionPolicy) -> Void
    ) {
        guard let frame = action.targetFrame,
              let url = action.request.url else {
            decisionHandler(.cancel)
            return
        }
        let localHTTP = url.scheme == "http" && ["localhost", "127.0.0.1", "[::1]"].contains(url.host)
        let childAllowed = url.scheme == "https" || localHTTP || url.absoluteString == "about:blank"
        let allowed = frame.isMainFrame ? url == entry : childAllowed
        decisionHandler(allowed ? .allow : .cancel)
    }

    func userContentController(
        _ userContentController: WKUserContentController,
        didReceive message: WKScriptMessage
    ) {
        guard let page, let entry, page.url == entry,
              message.webView === page, message.frameInfo.isMainFrame,
              message.name == "jobsBridge", let body = message.body as? String,
              body.utf8.count <= 28,
              let match = body.wholeMatch(of: #/jobs:([1-9][0-9]{0,8}):(web|unity|flutter):(click|reply)/#),
              let id = Int(match.1) else {
            return
        }
        received += 1
        page.callAsyncJavaScript("window.jobsHostAck(id, count)",
                                 arguments: ["id": id, "count": received],
                                 in: nil,
                                 in: .page,
                                 completionHandler: nil)
    }
}
