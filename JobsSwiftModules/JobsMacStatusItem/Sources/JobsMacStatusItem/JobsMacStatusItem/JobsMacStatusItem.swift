//
//  JobsMacStatusItem.swift
//  JobsMacStatusItem
//
//  Created by Jobs on 2026年12月31日，星期四.
//

import AppKit

/// 宿主持有一个实例。菜单项在关闭时释放，业务闭包应弱捕获宿主。
@MainActor
public final class JobsMacStatusItem {

    private var item: NSStatusItem?
    private let statusBar: NSStatusBar

    public init(statusBar: NSStatusBar = .system) {
        self.statusBar = statusBar
    }

    public var isVisible: Bool {
        return item?.isVisible == true
    }

    /// 重复展示只替换内容，保持同一个系统菜单栏位置。
    @discardableResult
    public func show(
        symbol: String,
        label: String,
        commands: [JobsMacCommand]
    ) -> Self {
        let entry = item ?? statusBar.statusItem(withLength: NSStatusItem.squareLength)
        let image = NSImage(systemSymbolName: symbol,
                            accessibilityDescription: label)
        image?.isTemplate = true
        entry.button?.image = image
        entry.button?.title = image == nil ? String(label.prefix(1)) : ""
        entry.button?.toolTip = label
        entry.menu = Self.menu(title: label,
                               commands: commands)
        entry.isVisible = true
        item = entry
        return self
    }

    @discardableResult
    public func hide() -> Self {
        if let item {
            item.menu = nil
            statusBar.removeStatusItem(item)
            self.item = nil
        }
        return self
    }

    public static func menu(
        title: String,
        commands: [JobsMacCommand]
    ) -> NSMenu {
        let menu = NSMenu(title: title)
        for command in commands {
            let entry = NSMenuItem(title: command.title,
                                   action: #selector(JobsMacCommand.invoke),
                                   keyEquivalent: command.key)
            entry.representedObject = command
            entry.target = command
            menu.addItem(entry)
        }
        return menu
    }

}
