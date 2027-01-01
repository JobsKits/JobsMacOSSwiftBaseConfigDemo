//
//  JobsMacFileInfo.swift
//  JobsMacFiles
//
//  Created by Jobs on 2026年12月31日，星期四.
//

import Foundation

/// 在选取时读取一次属性，不持有文件句柄或持久化书签。
public struct JobsMacFileInfo: Sendable {

    public let url: URL
    public let size: Int64?
    public let modifiedAt: Date?

    public var name: String {
        return url.lastPathComponent
    }
}
