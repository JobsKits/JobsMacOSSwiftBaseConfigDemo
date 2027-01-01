//
//  JobsMacCommand.swift
//  JobsMacStatusItem
//
//  Created by Jobs on 2026年12月31日，星期四.
//

import AppKit

@MainActor
public final class JobsMacCommand: NSObject {

    public let title: String
    public let key: String
    private let action: () -> Void

    public init(
        _ title: String,
        key: String = "",
        action: @escaping () -> Void
    ) {
        self.title = title
        self.key = key
        self.action = action
    }

    @objc func invoke() {
        action()
    }
}
