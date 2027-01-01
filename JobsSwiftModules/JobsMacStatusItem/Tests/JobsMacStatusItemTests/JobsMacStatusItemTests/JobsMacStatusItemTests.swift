//
//  JobsMacStatusItemTests.swift
//  JobsMacStatusItemTests
//
//  Created by Jobs on 2026年12月31日，星期四.
//

import AppKit
import XCTest
import JobsMacStatusItem // 验证菜单动作的持有与释放

final class JobsMacStatusItemTests: XCTestCase {

    @MainActor
    func testMenuRetainsCommandsUntilRemoval() async throws {
        _ = NSApplication.shared
        var count = 0
        weak var command: JobsMacCommand?
        autoreleasepool {
            let menu = JobsMacStatusItem.menu(title: "Lab",
                                              commands: [JobsMacCommand("Run",
                                                                        key: "1") {
                count += 1
            }])
            command = menu.item(at: 0)?.target as? JobsMacCommand
            XCTAssertEqual(menu.item(at: 0)?.keyEquivalent,
                           "1")
            menu.performActionForItem(at: 0)
            XCTAssertEqual(count,
                           1)
            menu.removeAllItems()
        }
        XCTAssertNil(command)
    }

    @MainActor
    func testHideIsIdempotent() async {
        let controller = JobsMacStatusItem()
        controller.hide()
            .hide()
        XCTAssertFalse(controller.isVisible)
    }
}
