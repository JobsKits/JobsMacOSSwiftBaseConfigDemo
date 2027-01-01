//
//  JobsMacFilesTests.swift
//  JobsMacFilesTests
//
//  Created by Jobs on 2026年12月31日，星期四.
//

import XCTest
@testable import JobsMacFiles // 文件元数据与原子写入

final class JobsMacFilesTests: XCTestCase {

    func testTextRoundTripAndMetadata() throws {
        let directory = FileManager.default.temporaryDirectory
            .appendingPathComponent(UUID().uuidString)
        try FileManager.default.createDirectory(at: directory,
                                                withIntermediateDirectories: true)
        defer {
            try? FileManager.default.removeItem(at: directory)
        }
        let url = directory.appendingPathComponent("测试 输出.txt")
        let text = "Jobs 模块\n🐾"
        try JobsMacFiles.writeText(text,
                                   to: url)
        let snapshot = try JobsMacFiles.info(for: url)
        XCTAssertEqual(snapshot.name,
                       "测试 输出.txt")
        XCTAssertEqual(snapshot.size,
                       Int64(text.utf8.count))
        XCTAssertNotNil(snapshot.modifiedAt)
        XCTAssertEqual(try Data(contentsOf: url),
                       Data(text.utf8))

        try JobsMacFiles.writeText("A",
                                   to: url)
        XCTAssertEqual(try JobsMacFiles.info(for: snapshot.url).size,
                       1)
        try FileManager.default.removeItem(at: url)
        XCTAssertThrowsError(try JobsMacFiles.info(for: snapshot.url))
    }

    func testRejectsDirectoriesAndRemoteURLs() throws {
        XCTAssertThrowsError(try JobsMacFiles.info(for: FileManager.default.temporaryDirectory))
        let remote = try XCTUnwrap(URL(string: "https://example.invalid/file.txt"))
        XCTAssertThrowsError(try JobsMacFiles.info(for: remote))
        XCTAssertThrowsError(try JobsMacFiles.writeText("A",
                                                        to: remote))
    }
}
