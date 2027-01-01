//
//  JobsLabModel+Menu.swift
//  JobsMacOSSwift
//
//  Created by Jobs on 2026年12月31日，星期四.
//

import AppKit
import JobsMacStatusItem // 将闭包命令转换为系统菜单

extension JobsLabModel {

    func installMainMenu() {
        let app = ProcessInfo.processInfo.processName
        let root = NSMenu.make(title: app)
        let application = NSMenu.make(title: app)
        application.addItem(withTitle: text("quit") + " " + app,
                            action: #selector(NSApplication.terminate(_:)),
                            keyEquivalent: "q")
        let edit = NSMenu.make(title: text("edit"))
        let selectors = [#selector(NSText.cut(_:)),
                         #selector(NSText.copy(_:)),
                         #selector(NSText.paste(_:)),
                         #selector(NSText.selectAll(_:))]
        let labels = ["cut",
                      "copy",
                      "paste",
                      "all"]
        let keys = ["x",
                    "c",
                    "v",
                    "a"]
        for index in labels.indices {
            edit.addItem(withTitle: text(labels[index]),
                         action: selectors[index],
                         keyEquivalent: keys[index])
        }
        var commands = (0..<5).map { index in
            JobsMacCommand(title(at: index),
                           key: String(index + 1)) { [weak self] in
                self?.select(index)
            }
        }
        commands.append(JobsMacCommand(text("minimize"),
                                       key: "m") { [weak self] in
            self?.window?.miniaturize(nil)
        })
        commands.append(JobsMacCommand(text("close"),
                                       key: "w") { [weak self] in
            self?.window?.performClose(nil)
        })
        let labs = JobsMacStatusItem.menu(title: sidebarTitle,
                                          commands: commands)
        for menu in [application,
                     edit,
                     labs] {
            let item = root.addItem(withTitle: menu.title,
                                    action: nil,
                                    keyEquivalent: "")
            item.submenu = menu
        }
        NSApp.mainMenu = root
    }
}

private extension NSMenu {

    static func make(title: String) -> NSMenu {
        return NSMenu(title: title)
    }
}
