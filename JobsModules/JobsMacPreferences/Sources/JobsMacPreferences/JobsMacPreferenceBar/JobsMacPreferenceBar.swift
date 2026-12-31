//
//  JobsMacPreferenceBar.swift
//  JobsMacPreferences
//
//  Created by Jobs on 2026年12月31日，星期四.
//

import AppKit
import Combine

/// 在 AppKit 中直接安装，SwiftUI 可用 NSViewRepresentable 承载同一个控件。
@MainActor
public final class JobsMacPreferenceBar: NSView {

    private let preferences: JobsMacPreferences
    private let themeButton = NSButton.makePreferenceTrigger("preferences.theme")
    private let languageButton = NSButton.makePreferenceTrigger("preferences.language")
    private let choicePanel = JobsMacChoicePanel()
    private var changes: AnyCancellable?

    public init(preferences: JobsMacPreferences) {
        self.preferences = preferences
        super.init(frame: .zero)
        for button in [themeButton,
                       languageButton] {
            button.target = self
            button.action = #selector(toggleMenu(_:))
            addSubview(button)
        }
        NSLayoutConstraint.activate([themeButton.leadingAnchor.constraint(equalTo: leadingAnchor),
                                     themeButton.centerYAnchor.constraint(equalTo: centerYAnchor),
                                     languageButton.leadingAnchor.constraint(equalTo: themeButton.trailingAnchor,
                                                                            constant: 8),
                                     languageButton.centerYAnchor.constraint(equalTo: centerYAnchor),
                                     languageButton.trailingAnchor.constraint(equalTo: trailingAnchor)])
        refresh()
        setFrameSize(intrinsicContentSize)
        changes = preferences.objectWillChange
            .receive(on: RunLoop.main)
            .sink { [weak self] _ in
                self?.refresh()
            }
    }

    @available(*, unavailable)
    public required init?(coder: NSCoder) {
        return nil
    }

    public override var intrinsicContentSize: NSSize {
        let width = languageButton.intrinsicContentSize.width + themeButton.intrinsicContentSize.width + 8
        return NSSize(width: min(width, 310),
                      height: 32)
    }

    public override func viewWillMove(toWindow newWindow: NSWindow?) {
        choicePanel.dismiss(animated: false)
        super.viewWillMove(toWindow: newWindow)
    }

    private func refresh() {
        let language = preferences.language
        let theme = preferences.theme
        let symbols: [JobsMacTheme: String] = [.light: "sun.max",
                                               .dark: "moon",
                                               .system: "circle.lefthalf.filled",
                                               .glass: "drop"]
        themeButton.byContent(preferences.text("theme"),
                              symbol: symbols[theme] ?? "circle.lefthalf.filled",
                              value: preferences.text(theme.rawValue))
        languageButton.byContent(preferences.text("language"),
                                 symbol: "globe",
                                 value: language == .system ? preferences.text("system") : language.name)
        invalidateIntrinsicContentSize()
    }

    @objc private func toggleMenu(_ sender: NSButton) {
        if choicePanel.anchor === sender {
            choicePanel.dismiss(animated: true)
            return
        }
        if sender === themeButton {
            let themes = JobsMacTheme.allCases
            let names = themes.map {
                preferences.text($0.rawValue)
            }
            choicePanel.present(below: sender,
                                names: names,
                                selected: themes.firstIndex(of: preferences.theme) ?? 0) { [weak preferences] index in
                preferences?.theme = themes[index]
            }
        } else {
            let languages = JobsMacLanguage.allCases
            let names = languages.map {
                $0 == .system ? "🌐 " + preferences.text("system") : $0.name
            }
            choicePanel.present(below: sender,
                                names: names,
                                selected: languages.firstIndex(of: preferences.language) ?? 0) { [weak preferences] index in
                preferences?.language = languages[index]
            }
        }
    }
}

private extension NSButton {

    static func makePreferenceTrigger(_ id: String) -> NSButton {
        let trigger = NSButton(title: "",
                               target: nil,
                               action: nil)
        trigger.translatesAutoresizingMaskIntoConstraints = false
        trigger.bezelStyle = .rounded
        trigger.imagePosition = .imageLeading
        trigger.setAccessibilityIdentifier(id)
        return trigger
    }

    @discardableResult
    func byContent(
        _ label: String,
        symbol: String,
        value: String
    ) -> Self {
        image = NSImage(systemSymbolName: symbol,
                        accessibilityDescription: nil)
        title = " " + label + "  ▾"
        toolTip = label + " · " + value
        setAccessibilityLabel(label)
        setAccessibilityValue(value)
        return self
    }
}
