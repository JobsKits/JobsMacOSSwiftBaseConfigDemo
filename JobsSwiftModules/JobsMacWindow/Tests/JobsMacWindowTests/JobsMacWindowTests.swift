//
//  JobsMacWindowTests.swift
//  JobsMacWindowTests
//
//  Created by Jobs on 2026年12月31日，星期四.
//

import AppKit
import XCTest
@testable import JobsMacWindow // 分屏与恢复位置计算

final class JobsMacWindowTests: XCTestCase {

    private let visible = CGRect(x: -1511,
                                 y: 42,
                                 width: 1511,
                                 height: 900)

    private let current = CGRect(x: -950,
                                 y: 90,
                                 width: 720,
                                 height: 580)

    private func frame(
        _ placement: JobsMacWindow.Placement,
        saved: CGRect? = nil,
        minimumWidth: CGFloat = 640,
        maximumWidth: CGFloat = 2000
    ) throws -> CGRect {
        return try XCTUnwrap(JobsMacWindow.frame(for: placement,
                                                 current: current,
                                                 original: saved,
                                                 visible: visible,
                                                 minimum: CGSize(width: minimumWidth,
                                                                 height: 400),
                                                 maximum: CGSize(width: maximumWidth,
                                                                 height: 2000)))
    }

    func testAdjacentHalvesOnSecondaryScreen() throws {
        let left = try frame(.left)
        let right = try frame(.right)
        XCTAssertEqual(left.maxX,
                       right.minX)
        XCTAssertEqual(left.union(right),
                       visible)
    }

    func testCenterKeepsSize() throws {
        let centered = try frame(.center)
        XCTAssertEqual(centered.size,
                       current.size)
        XCTAssertEqual(centered.midX,
                       visible.midX)
        XCTAssertEqual(centered.midY,
                       visible.midY)
    }

    func testSizeLimitsKeepEdgesVisible() throws {
        let right = try frame(.right,
                              minimumWidth: 880)
        XCTAssertEqual(right.width,
                       880)
        XCTAssertEqual(right.maxX,
                       visible.maxX)
        let left = try frame(.left,
                             maximumWidth: 700)
        XCTAssertEqual(left.width,
                       700)
        XCTAssertEqual(left.minX,
                       visible.minX)
    }

    func testRestoreAfterMonitorRemoved() throws {
        let removed = CGRect(x: 500,
                             y: -200,
                             width: 1850,
                             height: 950)
        XCTAssertEqual(try frame(.restore,
                                 saved: removed),
                       visible)
        XCTAssertEqual(try frame(.restore,
                                 saved: current),
                       current)
    }

    func testNoSnapshotOrUnusableDisplay() {
        let minimum = CGSize(width: 320,
                             height: 200)
        XCTAssertNil(JobsMacWindow.frame(for: .restore,
                                         current: current,
                                         original: nil,
                                         visible: visible,
                                         minimum: minimum,
                                         maximum: visible.size))
        XCTAssertNil(JobsMacWindow.frame(for: .left,
                                         current: current,
                                         original: nil,
                                         visible: .zero,
                                         minimum: minimum,
                                         maximum: visible.size))
    }
}
