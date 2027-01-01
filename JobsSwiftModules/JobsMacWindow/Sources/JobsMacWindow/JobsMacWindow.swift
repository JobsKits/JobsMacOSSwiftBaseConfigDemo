//
//  JobsMacWindow.swift
//  JobsMacWindow
//
//  Created by Jobs on 2026年12月31日，星期四.
//

import AppKit

/// 每扇窗口持有一个实例。连续调整时保留第一次调整前的窗口位置。
@MainActor
public final class JobsMacWindow {

    public enum Placement {
        case center
        case left
        case right
        case restore
    }

    private weak var owner: NSWindow?
    private var original: CGRect?

    public init() {}

    public var canRestore: Bool {
        return owner != nil && original != nil
    }

    /// 全屏、目标屏幕不可用或窗口最小尺寸超出工作区时不移动窗口。
    @discardableResult
    public func apply(
        _ placement: Placement,
        to window: NSWindow
    ) -> Bool {
        guard !window.styleMask.contains(.fullScreen),
              let currentScreen = window.screen ?? NSScreen.main else {
            return false
        }
        let saved = owner === window ? original : nil
        let screen: NSScreen
        if placement == .restore, let saved {
            /// 拔掉原显示器后回到当前屏幕，避免窗口恢复到桌面以外。
            screen = NSScreen.screens.first {
                $0.frame.contains(CGPoint(x: saved.midX,
                                          y: saved.midY))
            } ?? currentScreen
        } else {
            screen = currentScreen
        }
        let before = window.frame
        guard let target = Self.frame(for: placement,
                                      current: before,
                                      original: saved,
                                      visible: screen.visibleFrame,
                                      minimum: window.minSize,
                                      maximum: window.maxSize) else {
            return false
        }
        if placement == .restore {
            owner = nil
            original = nil
        } else if saved == nil {
            owner = window
            original = before
        }
        window.setFrame(target,
                        display: true)
        return true
    }

    @discardableResult
    public func setFloating(
        _ enabled: Bool,
        on window: NSWindow
    ) -> Self {
        window.level = enabled ? .floating : .normal
        return self
    }

    /// 以各屏幕的可用区域为准。半屏宽度不足时保留最小宽度并贴边。
    nonisolated static func frame(
        for placement: Placement,
        current: CGRect,
        original: CGRect?,
        visible: CGRect,
        minimum: CGSize,
        maximum: CGSize
    ) -> CGRect? {
        guard !visible.isEmpty,
              visible.width >= minimum.width,
              visible.height >= minimum.height,
              maximum.width >= minimum.width,
              maximum.height >= minimum.height else {
            return nil
        }

        var proposed: CGRect
        switch placement {
        /// 以现有尺寸居中。
        case .center:
            proposed = current
        /// 奇数宽时多出的一点分配给右半屏。
        case .left, .right:
            proposed = visible
            let half = floor(visible.width / 2)
            proposed.size.width = placement == .left ? half : visible.width - half
        /// 恢复前先确认有可用快照。
        case .restore:
            guard let original else {
                return nil
            }
            proposed = original
        }

        let width = min(max(proposed.width,
                            minimum.width),
                        maximum.width,
                        visible.width)
        let height = min(max(proposed.height,
                             minimum.height),
                         maximum.height,
                         visible.height)
        var x = proposed.minX
        var y = proposed.minY
        if placement == .center {
            x = visible.midX - width / 2
            y = visible.midY - height / 2
        } else if placement == .right {
            x = visible.maxX - width
        }
        return CGRect(x: min(max(x,
                                 visible.minX),
                             visible.maxX - width),
                      y: min(max(y,
                                 visible.minY),
                             visible.maxY - height),
                      width: width,
                      height: height)
    }
}
