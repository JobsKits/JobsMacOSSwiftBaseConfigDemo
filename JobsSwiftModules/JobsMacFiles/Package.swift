// swift-tools-version: 5.9
//
//  Package.swift
//  JobsMacFiles
//
//  Created by Jobs on 2026年12月31日，星期四.
//

import PackageDescription

let package = Package(name: "JobsMacFiles",
                      platforms: [.macOS(.v13)],
                      products: [.library(name: "JobsMacFiles",
                                          targets: ["JobsMacFiles"])],
                      targets: [.target(name: "JobsMacFiles"),
                                .testTarget(name: "JobsMacFilesTests",
                                            dependencies: ["JobsMacFiles"])])
