//
//  JobsMacLanguage.swift
//  JobsMacPreferences
//
//  Created by Jobs on 2026年12月31日，星期四.
//

import Foundation

public enum JobsMacLanguage: String,
                             CaseIterable,
                             Sendable {

    case system
    case simplifiedChinese = "zh-Hans"
    case traditionalChinese = "zh-Hant"
    case tibetan = "bo"
    case english = "en"
    case japanese = "ja"
    case french = "fr"
    case spanish = "es"
    case german = "de"
    case russian = "ru"
    case korean = "ko"

    /// 按用户偏好逐个匹配。中文显式文字优先，缺省时由地区推断。
    public static func resolve(_ candidates: [String]) -> Self {
        for candidate in candidates {
            let language = Locale.Language(identifier: candidate)
            guard let code = language.languageCode?.identifier else {
                continue
            }
            if code == "zh" {
                return language.script?.identifier == "Hant" ? .traditionalChinese : .simplifiedChinese
            }
            if let known = Self(rawValue: code), known != .system {
                return known
            }
        }
        return .english
    }

    /// 自称随选项固定，只有跟随系统的名称需要按当前语言翻译。
    var name: String {
        switch self {
        /// 使用当前语言的“跟随系统”文案。
        case .system:
            return ""
        /// 简体中文
        case .simplifiedChinese:
            return "🇨🇳 简体中文"
        /// 繁体中文
        case .traditionalChinese:
            return "🇨🇳 繁體中文"
        /// 藏文
        case .tibetan:
            return "🇨🇳 བོད་ཡིག"
        /// 英文
        case .english:
            return "🇬🇧 English"
        /// 日文
        case .japanese:
            return "🇯🇵 日本語"
        /// 法文
        case .french:
            return "🇫🇷 Français"
        /// 西班牙文
        case .spanish:
            return "🇪🇸 Español"
        /// 德文
        case .german:
            return "🇩🇪 Deutsch"
        /// 俄文
        case .russian:
            return "🇷🇺 Русский"
        /// 韩文
        case .korean:
            return "🇰🇷 한국어"
        }
    }
}
