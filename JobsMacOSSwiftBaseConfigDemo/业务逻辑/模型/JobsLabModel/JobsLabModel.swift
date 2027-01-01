//
//  JobsLabModel.swift
//  JobsMacOSSwift
//
//  Created by Jobs on 2026年12月31日，星期四.
//

import AppKit
import Combine
import JobsMacFiles       // 文件面板
import JobsMacWindow      // 窗口控制
import JobsMacStatusItem  // 菜单与命令
import JobsMacPasteboard  // 文本剪贴板
import JobsMacPreferences // 本地外观与语言

/// 只负责编排宿主界面，组件层不依赖演示状态。
@MainActor
final class JobsLabModel: NSObject,
                          ObservableObject {

    private static let strings = JobsLabModel.loadStrings()
    private static let keys = ["window",
                               "files",
                               "board",
                               "menu",
                               "bridge"]
    private static let symbols = ["macwindow",
                                  "folder",
                                  "doc.on.clipboard",
                                  "menubar.rectangle",
                                  "arrow.left.arrow.right"]
    private static let modules = ["JobsMacWindow",
                                  "JobsMacFiles",
                                  "JobsMacPasteboard",
                                  "JobsMacStatusItem",
                                  "WKWebView"]
    let preferences = JobsMacPreferences()
    let layout = JobsMacWindow()
    let board = JobsMacPasteboard()
    let statusItem = JobsMacStatusItem()
    private var subscriptions = Set<AnyCancellable>()
    private let canvas = JobsLabPreview()
    private var fileText = "Hello, MacOS!"
    private var boardText = "Hello, MacOS!"
    weak var window: NSWindow?
    private(set) var selected = 0
    var onChange: (() -> Void)?
    var file: JobsMacFileInfo?
    var fileNotice: String?
    var fileError: String?
    var boardNotice = "ready"
    var layoutUnavailable = false
    var busy = false
    lazy var preferenceBar: NSView = JobsMacPreferenceBar(preferences: preferences)

    var previewView: NSView {
        return canvas
    }

    var usesGlass: Bool {
        return preferences.usesGlass
    }

    var sidebarTitle: String {
        return text("labs")
    }

    var draftLabel: String {
        return text("draft")
    }

    var draft: String {
        get {
            return selected == 1 ? fileText : boardText
        }
        set {
            if selected == 1 {
                fileText = newValue
            } else {
                boardText = newValue
            }
        }
    }

    var subtitle: String {
        return text(Self.keys[selected] + "Hint")
    }

    var isBridge: Bool {
        return Self.keys[selected] == "bridge"
    }

    var isEditing: Bool {
        return selected == 1 || selected == 2
    }

    var actions: [String] {
        return actionKeys.map(text)
    }

    func text(_ key: String) -> String {
        let values = Self.strings[key]
        return values?[preferences.languageCode] ?? values?["en"] ?? key
    }

    func title(at index: Int) -> String {
        return text(Self.keys[index])
    }

    func module(at index: Int) -> String {
        return Self.modules[index]
    }

    func symbol(at index: Int) -> String {
        return Self.symbols[index]
    }

    func select(_ index: Int) {
        guard Self.keys.indices.contains(index), !busy else {
            return
        }
        selected = index
        refresh()
    }

    func attach(to window: NSWindow) {
        guard self.window !== window else {
            return
        }
        subscriptions.removeAll()
        self.window = window
        preferences.objectWillChange.receive(on: RunLoop.main)
            .sink { [weak self] _ in
                self?.applyPreferences()
            }
            .store(in: &subscriptions)
        for notification in [NSWindow.didMoveNotification,
                             NSWindow.didResizeNotification,
                             NSWindow.didChangeScreenNotification] {
            NotificationCenter.default.publisher(for: notification,
                                                 object: window)
                .sink { [weak self] _ in
                    self?.canvas.needsDisplay = true
                }
                .store(in: &subscriptions)
        }
        NotificationCenter.default.publisher(for: NSWindow.willCloseNotification,
                                             object: window)
            .sink { [weak self] _ in
                self?.statusItem.hide()
            }
            .store(in: &subscriptions)
        applyPreferences()
    }

    func refresh() {
        canvas.update(model: self)
        objectWillChange.send()
        onChange?()
    }

    private func applyPreferences() {
        guard let window else {
            return
        }
        preferences.apply(to: window)
        installMainMenu()
        if statusItem.isVisible {
            showStatusItem()
        }
        refresh()
    }

    private static func loadStrings() -> [String: [String: String]] {
        guard let url = Bundle.main.url(forResource: "LabStrings",
                                        withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let table = try? JSONDecoder().decode([String: [String: String]].self,
                                                     from: data) else {
            assertionFailure("LabStrings.json")
            return [:]
        }
        return table
    }
}
