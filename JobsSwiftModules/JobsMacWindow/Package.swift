// swift-tools-version: 5.9
//
//  Package.swift
//  JobsMacWindow
//
//  Created by Jobs on 2026年12月31日，星期四.
//

import PackageDescription

let package = Package(name: "JobsMacWindow",
                      platforms: [.macOS(.v13)],
                      products: [.library(name: "JobsMacWindow",
                                          targets: ["JobsMacWindow"])],
                      targets: [.target(name: "JobsMacWindow"),
                                .testTarget(name: "JobsMacWindowTests",
                                            dependencies: ["JobsMacWindow"])])
