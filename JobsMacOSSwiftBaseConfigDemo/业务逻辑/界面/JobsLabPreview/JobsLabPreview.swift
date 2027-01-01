//
//  JobsLabPreview.swift
//  JobsMacOSSwift
//
//  Created by Jobs on 2026年12月31日，星期四.
//

import AppKit
import JobsMacFiles // 展示文件属性

/// 示意图使用实际可用屏幕与窗口坐标。切换页面不会采集截图或读取剪贴板。
@MainActor
final class JobsLabPreview: NSView {

    private var bridge: JobsBridgePage?
    private weak var model: JobsLabModel?

    func update(model: JobsLabModel) {
        self.model = model
        if model.isBridge {
            if bridge == nil {
                bridge = JobsBridgePage()
                bridge?.attach(to: self)
            }
            bridge?.update(language: model.preferences.languageCode)
            setAccessibilityElement(false)
            return
        }
        bridge?.detach()
        bridge = nil
        setAccessibilityElement(true)
        setAccessibilityRole(.image)
        setAccessibilityLabel(model.title(at: model.selected))
        needsDisplay = true
    }

    override func viewDidChangeEffectiveAppearance() {
        super.viewDidChangeEffectiveAppearance()
        if let model {
            bridge?.update(language: model.preferences.languageCode)
        }
        needsDisplay = true
    }

    override func draw(_ dirtyRect: NSRect) {
        guard let model, !model.isBridge else {
            return
        }
        let accent = NSColor.controlAccentColor
        fill(bounds,
             radius: 15,
             color: accent.withAlphaComponent(0.07))
        if model.selected == 0, let window, let screen = window.screen {
            drawDesktop(window: window,
                        screen: screen.visibleFrame)
            return
        }
        let enabled = model.statusItem.isVisible
        let symbol = model.selected == 3 && enabled ? "menubar.arrow.up.rectangle" : model.symbol(at: model.selected)
        let icon = NSImage(systemSymbolName: symbol,
                           accessibilityDescription: nil)?
            .withSymbolConfiguration(.init(paletteColors: [accent]))
        let size = min(58, bounds.height * 0.36)
        let imageRect = CGRect(x: bounds.midX - size / 2,
                               y: bounds.midY - size / 2 + 17,
                               width: size,
                               height: size)
        if let icon {
            let scale = min(size / icon.size.width,
                            size / icon.size.height)
            let width = icon.size.width * scale
            let height = icon.size.height * scale
            icon.draw(in: CGRect(x: imageRect.midX - width / 2,
                                 y: imageRect.midY - height / 2,
                                 width: width,
                                 height: height))
        }
        var caption = model.feedback
        if model.selected == 1 {
            caption = model.text("noFile")
            if let file = model.file {
                let size = file.size.map {
                    ByteCountFormatter.string(fromByteCount: $0,
                                              countStyle: .file)
                }
                let date = file.modifiedAt?.formatted(.dateTime.locale(model.preferences.locale)
                    .year()
                    .month()
                    .day()
                    .hour()
                    .minute())
                caption = [file.name,
                           size,
                           date].compactMap {
                    $0
                }.joined(separator: "  ·  ")
            }
        } else if model.selected == 2 {
            caption = "NSPasteboard.general"
        } else {
            caption = "NSStatusBar.system"
        }
        drawCaption(caption,
                    y: imageRect.minY - 32)
    }

    private func drawDesktop(
        window: NSWindow,
        screen: CGRect
    ) {
        guard screen.width > 0, screen.height > 0, bounds.height > 70 else {
            return
        }
        let scale = min((bounds.width - 52) / screen.width,
                        (bounds.height - 66) / screen.height)
        let size = CGSize(width: screen.width * scale,
                          height: screen.height * scale)
        let panel = CGRect(x: bounds.midX - size.width / 2,
                           y: (bounds.height - size.height) / 2 + 13,
                           width: size.width,
                           height: size.height)
        fill(panel.insetBy(dx: -4,
                           dy: -4),
             radius: 11,
             color: .labelColor)
        fill(panel,
             radius: 7,
             color: .controlBackgroundColor)
        let frame = window.frame
        let miniature = CGRect(x: panel.minX + (frame.minX - screen.minX) * scale,
                               y: panel.minY + (frame.minY - screen.minY) * scale,
                               width: frame.width * scale,
                               height: frame.height * scale).intersection(panel)
        if !miniature.isEmpty {
            fill(miniature,
                 radius: 6,
                 color: .controlAccentColor)
            for offset in 0..<3 where miniature.width > 34 {
                let dot = CGRect(x: miniature.minX + 6 + CGFloat(offset) * 6,
                                 y: miniature.maxY - 9,
                                 width: 3.5,
                                 height: 3.5)
                fill(dot,
                     radius: 2,
                     color: .alternateSelectedControlTextColor)
            }
        }
        let caption = "\(Int(frame.width)) × \(Int(frame.height)) pt"
        drawCaption(caption,
                    y: panel.minY - 29)
    }

    private func fill(
        _ rect: CGRect,
        radius: CGFloat,
        color: NSColor
    ) {
        color.setFill()
        NSBezierPath(roundedRect: rect,
                     xRadius: radius,
                     yRadius: radius).fill()
    }

    private func drawCaption(
        _ value: String,
        y: CGFloat
    ) {
        let style = NSMutableParagraphStyle()
        style.alignment = .center
        style.lineBreakMode = .byTruncatingMiddle
        let attributes: [NSAttributedString.Key: Any] = [
            .font: NSFont.monospacedDigitSystemFont(ofSize: 13,
                                                    weight: .medium),
            .foregroundColor: NSColor.labelColor,
            .paragraphStyle: style
        ]
        let rect = CGRect(x: 12,
                          y: y,
                          width: bounds.width - 24,
                          height: 20)
        (value as NSString).draw(in: rect,
                                 withAttributes: attributes)
        setAccessibilityValue(value)
    }
}
