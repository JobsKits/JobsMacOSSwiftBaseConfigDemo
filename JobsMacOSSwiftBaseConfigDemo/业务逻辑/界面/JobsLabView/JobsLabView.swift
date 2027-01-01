//
//  JobsLabView.swift
//  JobsMacOSSwift
//
//  Created by Jobs on 2026年12月31日，星期四.
//

import AppKit

/// 手动布局便于在缩放时同步预览，按钮按本地化后的实际宽度换行。
final class JobsLabView: NSView,
                         NSTextViewDelegate {

    private let model = JobsLabModel()
    private let sidebar = NSVisualEffectView.make(material: .sidebar)
    private let glass = NSVisualEffectView.make(material: .underWindowBackground)
    private let brand = NSTextField.makeLabel("Jobs",
                                             size: 24,
                                             weight: .bold)
    private let platform = NSTextField.makeLabel("AppKit · Swift",
                                                secondary: true)
    private let section = NSTextField.makeLabel(size: 12,
                                               weight: .semibold,
                                               secondary: true)
    private let module = NSTextField.makeLabel(secondary: true,
                                              code: true)
    private let title = NSTextField.makeLabel(size: 27,
                                             weight: .bold)
    private let hint = NSTextField.makeLabel(secondary: true)
    private let draftLabel = NSTextField.makeLabel(weight: .medium)
    private let feedback = NSTextField.makeLabel(secondary: true)
    private let editor = NSScrollView.makeEditor()
    private lazy var navigation = (0..<5).map { index in
        JobsLabButton.make(identifier: "lab.nav.\(index)") { [weak self] in
            self?.model.select(index)
        }.byNavigationStyle()
    }
    private lazy var actions = (0..<5).map { index in
        JobsLabButton.make(identifier: "lab.action.\(index)") { [weak self] in
            self?.model.performAction(at: index)
        }
    }

    private var textView: NSTextView? {
        return editor.documentView as? NSTextView
    }

    override var isFlipped: Bool {
        return true
    }

    func attach(to window: NSWindow) {
        for item in [glass,
                     sidebar,
                     brand,
                     platform,
                     section,
                     module,
                     model.preferenceBar,
                     title,
                     hint,
                     model.previewView,
                     draftLabel,
                     editor,
                     feedback] {
            addSubview(item)
        }
        for button in navigation + actions {
            addSubview(button)
        }
        textView?.delegate = self
        feedback.isSelectable = true
        feedback.maximumNumberOfLines = 3
        feedback.setAccessibilityIdentifier("lab.feedback")
        model.onChange = { [weak self] in
            self?.render()
        }
        model.attach(to: window)
    }

    func textDidChange(_ notification: Notification) {
        model.draft = textView?.string ?? ""
    }

    override func viewDidChangeEffectiveAppearance() {
        super.viewDidChangeEffectiveAppearance()
        if model.window != nil {
            updateSelection()
        }
    }

    private func updateSelection() {
        for (index, button) in navigation.enumerated() {
            button.show(title: model.title(at: index),
                        symbol: model.symbol(at: index),
                        active: model.selected == index)
        }
    }

    private func render() {
        updateSelection()
        glass.isHidden = !model.usesGlass
        section.stringValue = model.sidebarTitle
        module.stringValue = model.module(at: model.selected)
        title.stringValue = model.title(at: model.selected)
        hint.stringValue = model.subtitle
        feedback.isHidden = model.isBridge
        feedback.stringValue = model.feedback
        feedback.toolTip = model.feedback
        draftLabel.stringValue = model.draftLabel
        textView?.setAccessibilityLabel(model.draftLabel)
        editor.isHidden = !model.isEditing
        draftLabel.isHidden = !model.isEditing
        if model.isEditing, textView?.string != model.draft {
            textView?.string = model.draft
        }
        let titles = model.actions
        for (index, button) in actions.enumerated() {
            button.isHidden = !titles.indices.contains(index)
            if !button.isHidden {
                button.title = titles[index]
                button.isEnabled = model.isEnabled(at: index)
                button.bezelColor = index == 0 ? .controlAccentColor : nil
                button.sizeToFit()
            }
        }
        needsLayout = true
    }

    override func layout() {
        super.layout()
        let width = bounds.width
        let height = bounds.height
        let left: CGFloat = 236
        let contentWidth = width - left - 28
        guard contentWidth > 0 else {
            return
        }
        func place(
            _ view: NSView,
            _ x: CGFloat,
            _ y: CGFloat,
            _ w: CGFloat,
            _ h: CGFloat
        ) {
            view.frame = CGRect(x: x,
                                y: y,
                                width: w,
                                height: h)
        }
        glass.frame = bounds
        place(sidebar,
              0,
              0,
              208,
              height)
        place(brand,
              20,
              22,
              172,
              32)
        place(platform,
              20,
              57,
              172,
              21)
        place(section,
              20,
              104,
              176,
              21)
        for (index, button) in navigation.enumerated() {
            place(button,
                  12,
                  134 + CGFloat(index * 40),
                  184,
                  34)
        }
        let barWidth = model.preferenceBar.intrinsicContentSize.width
        place(model.preferenceBar,
              width - barWidth - 28,
              22,
              barWidth,
              32)
        place(module,
              left,
              30,
              contentWidth - barWidth,
              22)
        place(title,
              left,
              72,
              contentWidth,
              39)
        place(hint,
              left,
              116,
              contentWidth,
              42)
        if model.isBridge {
            place(model.previewView,
                  left,
                  158,
                  contentWidth,
                  max(0, height - 178))
            return
        }
        let previewHeight = min(model.isEditing ? 184 : 254, height - (model.isEditing ? 404 : 302))
        place(model.previewView,
              left,
              158,
              contentWidth,
              previewHeight)
        var y = 176 + previewHeight
        if model.isEditing {
            place(draftLabel,
                  left,
                  y,
                  contentWidth,
                  20)
            place(editor,
                  left,
                  y + 24,
                  contentWidth,
                  64)
            y += 104
        }
        var x = left
        for button in actions where !button.isHidden {
            let size = button.fittingSize
            let span = max(76, size.width + 8)
            if x + span > width - 28 {
                x = left
                y += 38
            }
            place(button,
                  x,
                  y,
                  span,
                  34)
            x += span + 6
        }
        place(feedback,
              left,
              y + 50,
              contentWidth,
              height - y - 52)
    }
}

private extension NSTextField {

    static func makeLabel(
        _ title: String = "",
        size: CGFloat = 13,
        weight: NSFont.Weight = .regular,
        secondary: Bool = false,
        code: Bool = false
    ) -> NSTextField {
        let label = NSTextField(wrappingLabelWithString: title)
        label.font = code ? .monospacedSystemFont(ofSize: size,
                                                  weight: weight) : .systemFont(ofSize: size,
                                                                               weight: weight)
        label.textColor = secondary ? .secondaryLabelColor : .labelColor
        label.isSelectable = false
        return label
    }
}

private extension NSVisualEffectView {

    static func make(material: NSVisualEffectView.Material) -> NSVisualEffectView {
        let view = NSVisualEffectView()
        view.material = material
        view.blendingMode = .behindWindow
        view.state = .active
        return view
    }
}

private extension NSScrollView {

    static func makeEditor() -> NSScrollView {
        let scroll = NSTextView.scrollableTextView()
        scroll.hasVerticalScroller = true
        scroll.borderType = .bezelBorder
        if let text = scroll.documentView as? NSTextView {
            text.isRichText = false
            text.font = .systemFont(ofSize: 13)
            text.textContainerInset = NSSize(width: 6,
                                             height: 6)
            text.setAccessibilityIdentifier("lab.draft")
        }
        return scroll
    }
}
