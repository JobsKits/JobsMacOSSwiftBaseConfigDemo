//
//  JobsMacPreferences.swift
//  JobsMacPreferences
//
//  Created by Jobs on 2026年12月31日，星期四.
//

import AppKit
import Combine

@MainActor
public final class JobsMacPreferences: ObservableObject {

    private enum Key {

        static let theme = "JobsMacPreferences.theme"
        static let language = "JobsMacPreferences.language"
    }

    private let defaults: UserDefaults
    private var subscriptions = Set<AnyCancellable>()

    @Published public var theme: JobsMacTheme {
        didSet {
            defaults.set(theme.rawValue,
                         forKey: Key.theme)
        }
    }

    @Published public var language: JobsMacLanguage {
        didSet {
            defaults.set(language.rawValue,
                         forKey: Key.language)
        }
    }

    public init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        theme = JobsMacTheme(rawValue: defaults.string(forKey: Key.theme) ?? "") ?? .system
        language = JobsMacLanguage(rawValue: defaults.string(forKey: Key.language) ?? "") ?? .system
        observeSystem()
    }

    public var languageCode: String {
        return effectiveLanguage.rawValue
    }

    public var locale: Locale {
        return Locale(identifier: languageCode)
    }

    public var usesGlass: Bool {
        let workspace = NSWorkspace.shared
        return theme == .glass
            && !workspace.accessibilityDisplayShouldReduceTransparency
            && !workspace.accessibilityDisplayShouldIncreaseContrast
    }

    public func apply(to window: NSWindow) {
        switch theme {
        /// 固定浅色。
        case .light:
            window.appearance = NSAppearance(named: .aqua)
        /// 固定深色。
        case .dark:
            window.appearance = NSAppearance(named: .darkAqua)
        /// 清除本窗覆盖，玻璃材质也服从当前系统外观。
        case .system, .glass:
            window.appearance = nil
        }
    }

    /// 只管理偏好控件文案，业务侧可按 languageCode 自行选择语言包。
    public func text(_ key: String) -> String {
        return Self.strings[effectiveLanguage]?[key] ?? Self.strings[.english]?[key] ?? key
    }

    private var effectiveLanguage: JobsMacLanguage {
        if language == .system {
            return JobsMacLanguage.resolve(Locale.preferredLanguages)
        }
        return language
    }

    private func observeSystem() {
        NotificationCenter.default.publisher(for: NSLocale.currentLocaleDidChangeNotification)
            .receive(on: RunLoop.main)
            .sink { [weak self] _ in
                guard let self, language == .system else {
                    return
                }
                objectWillChange.send()
            }
            .store(in: &subscriptions)

        NSWorkspace.shared.notificationCenter.publisher(for: NSWorkspace.accessibilityDisplayOptionsDidChangeNotification)
            .receive(on: RunLoop.main)
            .sink { [weak self] _ in
                self?.objectWillChange.send()
            }
            .store(in: &subscriptions)

        NSApp?.publisher(for: \.effectiveAppearance,
                         options: [.new])
            .receive(on: RunLoop.main)
            .sink { [weak self] _ in
                guard let self, theme == .system || theme == .glass else {
                    return
                }
                objectWillChange.send()
            }
            .store(in: &subscriptions)
    }

    private static let strings: [JobsMacLanguage: [String: String]] = [
        .simplifiedChinese: ["theme": "主题", "language": "语言", "light": "白天", "dark": "黑夜",
                             "system": "跟随系统", "glass": "液态玻璃"],
        .traditionalChinese: ["theme": "主題", "language": "語言", "light": "白天", "dark": "黑夜",
                              "system": "跟隨系統", "glass": "液態玻璃"],
        .tibetan: ["theme": "བརྗོད་གཞི།", "language": "སྐད་ཡིག", "light": "ཉིན་མོ།", "dark": "མཚན་མོ།",
                   "system": "མ་ལག་ལྟར།", "glass": "གཤེར་གཟུགས་ཤེལ།"],
        .english: ["theme": "Theme", "language": "Language", "light": "Light", "dark": "Dark",
                   "system": "System", "glass": "Liquid Glass"],
        .japanese: ["theme": "テーマ", "language": "言語", "light": "ライト", "dark": "ダーク",
                    "system": "システムに従う", "glass": "リキッドグラス"],
        .french: ["theme": "Thème", "language": "Langue", "light": "Clair", "dark": "Sombre",
                  "system": "Système", "glass": "Verre liquide"],
        .spanish: ["theme": "Tema", "language": "Idioma", "light": "Claro", "dark": "Oscuro",
                   "system": "Sistema", "glass": "Vidrio líquido"],
        .german: ["theme": "Design", "language": "Sprache", "light": "Hell", "dark": "Dunkel",
                  "system": "System", "glass": "Flüssigglas"],
        .russian: ["theme": "Тема", "language": "Язык", "light": "Светлая", "dark": "Тёмная",
                   "system": "Системная", "glass": "Жидкое стекло"],
        .korean: ["theme": "테마", "language": "언어", "light": "라이트", "dark": "다크",
                  "system": "시스템 설정", "glass": "리퀴드 글래스"]
    ]
}
