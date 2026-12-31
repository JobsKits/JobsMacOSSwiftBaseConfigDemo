//
//  JobsMacPreferencesTests.swift
//  JobsMacPreferencesTests
//
//  Created by Jobs on 2026年12月31日，星期四.
//

import AppKit
import XCTest
@testable import JobsMacPreferences  // 桌面主题、语言及偏好恢复

final class JobsMacPreferencesTests: XCTestCase {

    func testLanguageOrderAndFallback() {
        XCTAssertEqual(JobsMacLanguage.resolve(["it-IT",
                                                "ja-JP",
                                                "en"]),
                       .japanese)
        XCTAssertEqual(JobsMacLanguage.resolve(["bo-CN"]),
                       .tibetan)
        XCTAssertEqual(JobsMacLanguage.resolve(["pt-BR"]),
                       .english)
        XCTAssertEqual(JobsMacLanguage.resolve([]),
                       .english)
    }

    func testChineseScriptWinsOverRegion() {
        for code in ["zh-Hant-CN",
                     "zh_TW",
                     "zh-HK",
                     "zh-MO"] {
            XCTAssertEqual(JobsMacLanguage.resolve([code]),
                           .traditionalChinese)
        }
        for code in ["zh-Hans-HK",
                     "zh-CN",
                     "zh-SG",
                     "zh"] {
            XCTAssertEqual(JobsMacLanguage.resolve([code]),
                           .simplifiedChinese)
        }
    }

    @MainActor
    func testPreferenceRestoration() async throws {
        let suite = UUID().uuidString
        let defaults = try XCTUnwrap(UserDefaults(suiteName: suite))
        defer {
            defaults.removePersistentDomain(forName: suite)
        }
        let first = JobsMacPreferences(defaults: defaults)
        XCTAssertEqual(first.theme,
                       .system)
        XCTAssertEqual(first.language,
                       .system)
        XCTAssertFalse(first.usesGlass)
        first.theme = .glass
        first.language = .traditionalChinese
        let restored = JobsMacPreferences(defaults: defaults)
        XCTAssertEqual(restored.theme,
                       .glass)
        XCTAssertEqual(restored.languageCode,
                       "zh-Hant")
        XCTAssertEqual(restored.text("theme"),
                       "主題")
        restored.language = .english
        XCTAssertEqual(restored.text("theme"),
                       "Theme")
        XCTAssertEqual(restored.text("unknown"),
                       "unknown")
        restored.theme = .system
        restored.language = .system
        let reset = JobsMacPreferences(defaults: defaults)
        XCTAssertEqual(reset.language,
                       .system)
        XCTAssertEqual(reset.theme,
                       .system)
    }

    @MainActor
    func testPreferenceLabelsForAllLanguages() async throws {
        let suite = UUID().uuidString
        let defaults = try XCTUnwrap(UserDefaults(suiteName: suite))
        defer {
            defaults.removePersistentDomain(forName: suite)
        }
        let preferences = JobsMacPreferences(defaults: defaults)
        XCTAssertEqual(JobsMacLanguage.allCases.count,
                       11)
        XCTAssertEqual(JobsMacTheme.allCases.count,
                       4)
        for language in JobsMacLanguage.allCases where language != .system {
            preferences.language = language
            XCTAssertEqual(preferences.languageCode,
                           language.rawValue)
            for key in ["theme",
                        "language",
                        "light",
                        "dark",
                        "system",
                        "glass"] {
                XCTAssertNotEqual(preferences.text(key),
                                  key)
            }
        }
    }
}
