// swift-tools-version: 5.9
//
//  Package.swift
//  JobsMacPasteboard
//
//  Created by Jobs on 2026年12月31日，星期四.
//

import PackageDescription

let package = Package(name: "JobsMacPasteboard",
                      platforms: [.macOS(.v13)],
                      products: [.library(name: "JobsMacPasteboard",
                                          targets: ["JobsMacPasteboard"])],
                      targets: [.target(name: "JobsMacPasteboard"),
                                .testTarget(name: "JobsMacPasteboardTests",
                                            dependencies: ["JobsMacPasteboard"])])
