//
//  JobsLabModel+Actions.swift
//  JobsMacOSSwift
//
//  Created by Jobs on 2026年12月31日，星期四.
//

import AppKit
import JobsMacFiles      // 文件属性
import JobsMacWindow     // 窗口布局
import JobsMacStatusItem // 菜单栏命令

extension JobsLabModel {

    var actionKeys: [String] {
        switch selected {
        /// 窗口动作保持固定顺序。
        case 0:
            return ["center",
                    "left",
                    "right",
                    "restore",
                    window?.level == .floating ? "unpin" : "pin"]
        /// 选文件和保存草稿是独立操作。
        case 1:
            return ["open",
                    "finder",
                    "save"]
        /// 仅清空输入区，不清空系统剪贴板。
        case 2:
            return ["read",
                    "write",
                    "clear"]
        /// 网页自己呈现控件，避免显示菜单栏操作。
        case 4:
            return []
        /// 菜单栏项目按需存在。
        default:
            return [statusItem.isVisible ? "remove" : "add",
                    "minimize"]
        }
    }

    func isEnabled(at index: Int) -> Bool {
        guard !busy, actionKeys.indices.contains(index) else {
            return false
        }
        let key = actionKeys[index]
        if key == "restore" {
            return layout.canRestore
        }
        if key == "finder" {
            return file != nil
        }
        return true
    }

    func performAction(at index: Int) {
        guard let window, isEnabled(at: index) else {
            return
        }
        let key = actionKeys[index]
        switch selected {
        /// 真实调整当前窗口，首个快照留给还原操作。
        case 0:
            let placements: [JobsMacWindow.Placement] = [.center,
                                                         .left,
                                                         .right,
                                                         .restore]
            layoutUnavailable = false
            if index < placements.count {
                layoutUnavailable = !layout.apply(placements[index],
                                                  to: window)
            } else {
                layout.setFloating(key == "pin",
                                   on: window)
            }
        /// 系统面板显示时阻止重复发起。
        case 1:
            busy = true
            Task {
                await handleFile(key,
                                 window: window)
                busy = false
                refresh()
            }
        /// 读取不到纯文本时保留原始输入。
        case 2:
            if key == "read" {
                if let text = board.readText() {
                    draft = text
                    boardNotice = "read"
                } else {
                    boardNotice = "noText"
                }
            } else if key == "write" {
                boardNotice = !draft.isEmpty && board.write(draft) ? "write" : "failed"
            } else {
                draft = ""
                boardNotice = "ready"
            }
        /// 最小化后可从菜单栏重新显示。
        default:
            if key == "minimize" {
                window.miniaturize(nil)
            } else if statusItem.isVisible {
                statusItem.hide()
            } else {
                showStatusItem()
            }
        }
        refresh()
    }

    private func handleFile(
        _ key: String,
        window: NSWindow
    ) async {
        fileError = nil
        fileNotice = nil
        do {
            if key == "finder", let file {
                try JobsMacFiles.reveal(file.url)
                return
            }
            if key == "open" {
                guard let chosen = try await JobsMacFiles.chooseFile(in: window) else {
                    fileNotice = "cancel"
                    return
                }
                file = chosen
            } else {
                guard let url = try await JobsMacFiles.export(draft,
                                                             suggestedName: "Jobs.txt",
                                                             in: window) else {
                    fileNotice = "cancel"
                    return
                }
                file = try JobsMacFiles.info(for: url)
            }
        } catch {
            fileError = error.localizedDescription
        }
    }

    var feedback: String {
        switch selected {
        /// 缩放时由预览实时绘制尺寸。
        case 0:
            if layoutUnavailable {
                return text("failed")
            }
            return [window?.screen?.localizedName,
                    window?.level == .floating ? text("pin") : nil].compactMap {
                $0
            }.joined(separator: "  ·  ")
        /// 文件路径可复制，文件内容不会自动载入。
        case 1:
            if let fileError {
                return text("failed") + "  ·  " + fileError
            }
            return [fileNotice.map(text),
                    file?.url.path ?? text("noFile")].compactMap {
                $0
            }.joined(separator: "  ·  ")
        /// 成功时反馈具体操作。
        case 2:
            let prefix = ["read",
                          "write"].contains(boardNotice) ? "✓  " : ""
            return prefix + text(boardNotice)
        /// 回执在当前会话内由网页展示。
        case 4:
            return ""
        /// 菜单栏状态来自实际系统项。
        default:
            return text(statusItem.isVisible ? "on" : "off")
        }
    }

    func showStatusItem() {
        let show = JobsMacCommand(text("show")) { [weak self] in
            self?.window?.deminiaturize(nil)
            self?.window?.makeKeyAndOrderFront(nil)
            NSApp.activate(ignoringOtherApps: true)
        }
        let remove = JobsMacCommand(text("remove")) { [weak self] in
            self?.statusItem.hide()
            self?.refresh()
        }
        statusItem.show(symbol: "macwindow",
                        label: ProcessInfo.processInfo.processName,
                        commands: [show,
                                   remove])
    }
}
