// swift-tools-version: 5.9
//
//  Package.swift
//  JobsMacPreferences
//
//  Created by Jobs on 2026年12月31日，星期四.
//

import PackageDescription

let package = Package(name: "JobsMacPreferences",
                      platforms: [.macOS(.v13)],
                      products: [.library(name: "JobsMacPreferences",
                                          targets: ["JobsMacPreferences"])],
                      targets: [.target(name: "JobsMacPreferences"),
                                .testTarget(name: "JobsMacPreferencesTests",
                                            dependencies: ["JobsMacPreferences"])])
