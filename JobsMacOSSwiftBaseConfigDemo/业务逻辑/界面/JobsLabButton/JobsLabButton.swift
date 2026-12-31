//
//  JobsLabButton.swift
//  JobsMacOSSwift
//
//  Created by Jobs on 2026年12月31日，星期四.
//

import AppKit

final class JobsLabButton: NSButton {

    private var click: () -> Void = {}

    static func make(
        identifier: String,
        click: @escaping () -> Void
    ) -> JobsLabButton {
        let button = JobsLabButton(frame: .zero)
        button.setAccessibilityIdentifier(identifier)
        button.click = click
        button.target = button
        button.action = #selector(invoke)
        button.bezelStyle = .rounded
        button.controlSize = .large
        button.font = .systemFont(ofSize: 13,
                                  weight: .medium)
        return button
    }

    @discardableResult
    func byNavigationStyle() -> Self {
        isBordered = false
        alignment = .left
        imagePosition = .imageLeading
        imageScaling = .scaleProportionallyDown
        wantsLayer = true
        layer?.cornerRadius = 8
        return self
    }

    func show(
        title: String,
        symbol: String,
        active: Bool
    ) {
        self.title = "  " + title
        image = NSImage(systemSymbolName: symbol,
                        accessibilityDescription: nil)
        layer?.backgroundColor = active ? NSColor.controlAccentColor.cgColor : nil
        contentTintColor = active ? .alternateSelectedControlTextColor : .labelColor
        setAccessibilityLabel(title)
        setAccessibilitySelected(active)
    }

    @objc private func invoke() {
        click()
    }
}
