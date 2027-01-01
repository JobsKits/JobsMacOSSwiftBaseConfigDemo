//
//  JobsMacPasteboardTests.swift
//  JobsMacPasteboardTests
//
//  Created by Jobs on 2026年12月31日，星期四.
//

import AppKit
import XCTest
@testable import JobsMacPasteboard // 私有剪贴板验证

final class JobsMacPasteboardTests: XCTestCase {

    @MainActor
    func testExplicitReadAndWrite() {
        let board = NSPasteboard.withUniqueName()
        defer {
            board.releaseGlobally()
        }
        let clipboard = JobsMacPasteboard(board: board)
        let initialCount = clipboard.changeCount
        XCTAssertNil(clipboard.readText())
        XCTAssertEqual(clipboard.changeCount,
                       initialCount)

        let text = "你好，MacOS\n📝"
        XCTAssertTrue(clipboard.write(text))
        let writtenCount = clipboard.changeCount
        XCTAssertNotEqual(writtenCount,
                          initialCount)
        XCTAssertEqual(clipboard.readText(),
                       text)
        XCTAssertEqual(clipboard.changeCount,
                       writtenCount)
    }

    @MainActor
    func testUsesLiveBoardInsteadOfHistory() {
        let board = NSPasteboard.withUniqueName()
        defer {
            board.releaseGlobally()
        }
        let clipboard = JobsMacPasteboard(board: board)
        XCTAssertTrue(clipboard.write("first"))
        board.clearContents()
        XCTAssertNil(clipboard.readText())
        XCTAssertTrue(clipboard.write(""))
        XCTAssertEqual(clipboard.readText(),
                       "")
    }
}
