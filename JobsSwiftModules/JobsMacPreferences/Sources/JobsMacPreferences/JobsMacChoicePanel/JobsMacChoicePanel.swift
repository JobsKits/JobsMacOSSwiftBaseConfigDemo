//
//  JobsMacChoicePanel.swift
//  JobsMacPreferences
//
//  Created by Jobs on 2026年12月31日，星期四.
//

import AppKit
import Combine

/// 单个子面板承担两种下拉，不抢占当前编辑器的键盘焦点。
@MainActor
final class JobsMacChoicePanel: NSPanel,
                                NSTableViewDelegate,
                                NSTableViewDataSource {

    private(set) weak var anchor: NSButton?
    private let table = NSTableView()
    private let scroll = NSScrollView()
    private var names: [String] = []
    private var selected = 0
    private var onSelection: ((Int) -> Void)?
    private var monitor: Any?
    private var observations = Set<AnyCancellable>()

    init() {
        super.init(contentRect: .zero,
                   styleMask: [.borderless,
                               .nonactivatingPanel],
                   backing: .buffered,
                   defer: false)
        isReleasedWhenClosed = false
        isOpaque = false
        hasShadow = true
        backgroundColor = .clear
        let surface = NSVisualEffectView()
        surface.material = .popover
        surface.state = .active
        surface.wantsLayer = true
        surface.layer?.cornerRadius = 10
        surface.layer?.masksToBounds = true
        contentView = surface

        table.headerView = nil
        table.backgroundColor = .clear
        table.style = .plain
        table.rowHeight = 30
        table.intercellSpacing = .zero
        table.addTableColumn(NSTableColumn(identifier: NSUserInterfaceItemIdentifier("name")))
        table.delegate = self
        table.dataSource = self
        table.target = self
        table.action = #selector(selectRow)
        table.allowsEmptySelection = false
        scroll.drawsBackground = false
        scroll.hasVerticalScroller = true
        scroll.autohidesScrollers = true
        scroll.documentView = table
        scroll.translatesAutoresizingMaskIntoConstraints = false
        surface.addSubview(scroll)
        NSLayoutConstraint.activate([scroll.leadingAnchor.constraint(equalTo: surface.leadingAnchor),
                                     scroll.trailingAnchor.constraint(equalTo: surface.trailingAnchor),
                                     scroll.topAnchor.constraint(equalTo: surface.topAnchor),
                                     scroll.bottomAnchor.constraint(equalTo: surface.bottomAnchor)])
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        return nil
    }

    func present(
        below button: NSButton,
        names: [String],
        selected: Int,
        onSelection: @escaping (Int) -> Void
    ) {
        dismiss(animated: false)
        guard let host = button.window,
              let screen = host.screen?.visibleFrame,
              names.indices.contains(selected) else {
            return
        }

        let source = host.convertToScreen(button.convert(button.bounds,
                                                        to: nil))
        let width = min(screen.width, max(200, source.width))
        let height = min(CGFloat(names.count) * table.rowHeight, source.minY - screen.minY)
        guard height >= table.rowHeight else {
            return
        }
        let left = min(max(screen.minX, source.maxX - width), screen.maxX - width)
        let target = NSRect(x: left,
                            y: source.minY - height,
                            width: width,
                            height: height)
        anchor = button
        self.names = names
        self.selected = selected
        self.onSelection = onSelection
        appearance = host.effectiveAppearance
        table.setAccessibilityLabel(button.accessibilityLabel())
        table.reloadData()
        table.tableColumns.first?.width = width
        focus(selected)

        setFrame(collapsed(target),
                 display: false)
        host.addChildWindow(self,
                            ordered: .above)
        orderFront(nil)
        observe(host)
        animate(to: target) { [weak self] in
            guard let self, anchor === button else {
                return
            }
            table.scrollRowToVisible(table.selectedRow)
        }
    }

    func dismiss(animated: Bool) {
        guard anchor != nil || isVisible else {
            return
        }
        anchor = nil
        onSelection = nil
        observations.removeAll()
        if let monitor {
            NSEvent.removeMonitor(monitor)
            self.monitor = nil
        }
        if animated {
            animate(to: collapsed(frame)) { [weak self] in
                guard let self, anchor == nil else {
                    return
                }
                detach()
            }
        } else {
            detach()
        }
    }

    private func detach() {
        parent?.removeChildWindow(self)
        orderOut(nil)
    }

    private func collapsed(_ rect: NSRect) -> NSRect {
        return NSRect(x: rect.minX,
                      y: rect.maxY - 1,
                      width: rect.width,
                      height: 1)
    }

    private func animate(
        to target: NSRect,
        completion: @escaping () -> Void
    ) {
        NSAnimationContext.runAnimationGroup { context in
            context.duration = NSWorkspace.shared.accessibilityDisplayShouldReduceMotion ? 0 : 0.14
            animator().setFrame(target,
                                display: true)
        } completionHandler: {
            completion()
        }
    }

    private func observe(_ host: NSWindow) {
        for event in [NSWindow.didResignKeyNotification,
                      NSWindow.willMiniaturizeNotification,
                      NSWindow.willCloseNotification,
                      NSWindow.didResizeNotification,
                      NSWindow.didChangeScreenNotification] {
            NotificationCenter.default.publisher(for: event,
                                                 object: host)
                .sink { [weak self] _ in
                    self?.dismiss(animated: false)
                }
                .store(in: &observations)
        }
        monitor = NSEvent.addLocalMonitorForEvents(matching: [.leftMouseDown,
                                                               .rightMouseDown,
                                                               .otherMouseDown,
                                                               .keyDown]) { [weak self] event in
            return self?.handle(event) == true ? nil : event
        }
    }

    private func handle(_ event: NSEvent) -> Bool {
        if event.type != .keyDown {
            guard event.window !== self else {
                return false
            }
            if let anchor,
               event.window === anchor.window,
               anchor.bounds.contains(anchor.convert(event.locationInWindow,
                                                      from: nil)) {
                return false
            }
            dismiss(animated: false)
            return false
        }
        switch event.keyCode {
        /// 上箭头
        case 126:
            focus(max(0, table.selectedRow - 1))
        /// 下箭头
        case 125:
            focus(min(names.count - 1, table.selectedRow + 1))
        /// 回车、小键盘确认或空格
        case 36, 76, 49:
            selectRow()
        /// Esc 放弃选择
        case 53:
            dismiss(animated: true)
        /// 其余按键交回原窗口
        default:
            dismiss(animated: false)
            return false
        }
        return true
    }

    private func focus(_ index: Int) {
        table.selectRowIndexes(IndexSet(integer: index),
                               byExtendingSelection: false)
        table.scrollRowToVisible(index)
    }

    @objc private func selectRow() {
        let index = table.selectedRow
        guard names.indices.contains(index) else {
            return
        }
        let commit = onSelection
        dismiss(animated: true)
        commit?(index)
    }

    func numberOfRows(in tableView: NSTableView) -> Int {
        return names.count
    }

    func tableView(
        _ tableView: NSTableView,
        viewFor tableColumn: NSTableColumn?,
        row: Int
    ) -> NSView? {
        let prefix = row == selected ? "  ✓  " : "  \u{2003}  "
        let label = NSTextField(labelWithString: prefix + names[row])
        label.setAccessibilityLabel(names[row])
        return label
    }
}
