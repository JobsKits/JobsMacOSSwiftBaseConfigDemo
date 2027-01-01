// swift-tools-version: 5.9
//
//  Package.swift
//  JobsMacStatusItem
//
//  Created by Jobs on 2026年12月31日，星期四.
//

import PackageDescription

let package = Package(name: "JobsMacStatusItem",
                      platforms: [.macOS(.v13)],
                      products: [.library(name: "JobsMacStatusItem",
                                          targets: ["JobsMacStatusItem"])],
                      targets: [.target(name: "JobsMacStatusItem"),
                                .testTarget(name: "JobsMacStatusItemTests",
                                            dependencies: ["JobsMacStatusItem"])])
