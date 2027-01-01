//
//  JobsMacPasteboard.swift
//  JobsMacPasteboard
//
//  Created by Jobs on 2026年12月31日，星期四.
//

import AppKit

/// 只有显式调用 readText 和 write 才会接触剪贴板内容。
@MainActor
public final class JobsMacPasteboard {

    private let board: NSPasteboard

    public init(board: NSPasteboard = .general) {
        self.board = board
    }

    public var changeCount: Int {
        return board.changeCount
    }

    public func readText() -> String? {
        return board.string(forType: .string)
    }

    /// 先准备文本项，避免准备失败时清空用户已有内容。
    public func write(_ text: String) -> Bool {
        guard let item = NSPasteboardItem.make(text: text) else {
            return false
        }
        board.clearContents()
        return board.writeObjects([item])
    }
}

private extension NSPasteboardItem {

    static func make(text: String) -> NSPasteboardItem? {
        let item = NSPasteboardItem()
        guard item.setString(text,
                             forType: .string) else {
            return nil
        }
        return item
    }
}
