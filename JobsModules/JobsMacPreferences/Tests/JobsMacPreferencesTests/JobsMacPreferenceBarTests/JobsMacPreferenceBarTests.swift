//
//  JobsMacPreferenceBarTests.swift
//  JobsMacPreferencesTests
//
//  Created by Jobs on 2026年12月31日，星期四.
//

import AppKit
import XCTest
@testable import JobsMacPreferences  // 偏好条与下拉面板

@MainActor
final class JobsMacPreferenceBarTests: XCTestCase {

    func testAppearanceAndMenuChoices() async throws {
        _ = NSApplication.shared
        guard let screen = NSScreen.main else {
            throw XCTSkip("AppKit 需要可用的桌面会话")
        }
        let suite = UUID().uuidString
        let defaults = try XCTUnwrap(UserDefaults(suiteName: suite))
        let preferences = JobsMacPreferences(defaults: defaults)
        let area = screen.visibleFrame
        let rect = NSRect(x: area.midX - 200,
                          y: area.midY,
                          width: 400,
                          height: 150)
        let host = NSWindow(contentRect: rect,
                            styleMask: [.titled],
                            backing: .buffered,
                            defer: false)
        host.isReleasedWhenClosed = false
        defer {
            host.close()
            defaults.removePersistentDomain(forName: suite)
        }
        preferences.theme = .dark
        preferences.apply(to: host)
        XCTAssertEqual(host.appearance?.name,
                       .darkAqua)
        preferences.theme = .light
        preferences.apply(to: host)
        XCTAssertEqual(host.appearance?.name,
                       .aqua)
        for theme in [JobsMacTheme.system,
                      .glass] {
            preferences.theme = theme
            preferences.apply(to: host)
            XCTAssertNil(host.appearance)
        }

        let bar = JobsMacPreferenceBar(preferences: preferences)
        host.contentView?.addSubview(bar)
        for language in JobsMacLanguage.allCases {
            preferences.language = language
            await Task.yield()
            bar.setFrameSize(bar.intrinsicContentSize)
            bar.layoutSubtreeIfNeeded()
            XCTAssertLessThanOrEqual(bar.fittingSize.width,
                                     310)
        }
        let buttons = bar.subviews.compactMap {
            $0 as? NSButton
        }
        XCTAssertEqual(buttons.count,
                       2)
        let first = try XCTUnwrap(buttons.first)
        let second = try XCTUnwrap(buttons.last)
        XCTAssertLessThan(first.frame.maxX,
                          second.frame.minX)
        first.performClick(nil)
        let panel = try XCTUnwrap(host.childWindows?.first as? JobsMacChoicePanel)
        XCTAssertTrue(panel.anchor === first)
        second.performClick(nil)
        XCTAssertTrue(panel.anchor === second)
        XCTAssertEqual(host.childWindows?.count,
                       1)
        try await Task.sleep(nanoseconds: 250_000_000)
        let buttonFrame = host.convertToScreen(second.convert(second.bounds,
                                                              to: nil))
        XCTAssertEqual(panel.frame.maxY,
                       buttonFrame.minY,
                       accuracy: 1)
        let scroll = try XCTUnwrap(panel.contentView?.subviews.first as? NSScrollView)
        let table = try XCTUnwrap(scroll.documentView as? NSTableView)
        XCTAssertEqual(table.numberOfRows,
                       11)
        let index = try XCTUnwrap(JobsMacLanguage.allCases.firstIndex(of: .simplifiedChinese))
        table.selectRowIndexes(IndexSet(integer: index),
                               byExtendingSelection: false)
        XCTAssertTrue(table.sendAction(table.action,
                                       to: table.target))
        XCTAssertEqual(preferences.languageCode,
                       "zh-Hans")
        // 关闭动画结束后才解除父子窗口关系，繁忙时回调可能晚于动画时长。
        let deadline = ContinuousClock.now.advanced(by: .seconds(5))
        while panel.parent != nil && ContinuousClock.now < deadline {
            try await Task.sleep(for: .milliseconds(20))
        }
        XCTAssertNil(panel.anchor)
        XCTAssertNil(panel.parent)
    }
}
