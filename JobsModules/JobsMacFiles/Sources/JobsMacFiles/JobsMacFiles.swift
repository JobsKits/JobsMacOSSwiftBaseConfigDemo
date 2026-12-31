//
//  JobsMacFiles.swift
//  JobsMacFiles
//
//  Created by Jobs on 2026年12月31日，星期四.
//

import AppKit
import UniformTypeIdentifiers

public enum JobsMacFiles {

    @MainActor
    public static func chooseFile(in window: NSWindow) async throws -> JobsMacFileInfo? {
        let panel = NSOpenPanel.makeSingleFilePanel()
        guard await panel.beginSheetModal(for: window) == .OK,
              let url = panel.url else {
            return nil
        }
        return try info(for: url)
    }

    public static func info(for url: URL) throws -> JobsMacFileInfo {
        guard url.isFileURL else {
            throw CocoaError(.fileReadUnsupportedScheme)
        }
        /// 面板返回的 URL 可能缓存着旧属性，重新检查文件是否仍在。
        var source = url
        source.removeAllCachedResourceValues()
        let values = try source.resourceValues(forKeys: [.isDirectoryKey,
                                                         .isRegularFileKey,
                                                         .fileSizeKey,
                                                         .contentModificationDateKey])
        guard values.isRegularFile == true else {
            throw POSIXError(values.isDirectory == true ? .EISDIR : .EINVAL)
        }
        return JobsMacFileInfo(url: source,
                               size: values.fileSize.map(Int64.init),
                               modifiedAt: values.contentModificationDate)
    }

    @MainActor
    public static func export(
        _ text: String,
        suggestedName: String,
        in window: NSWindow
    ) async throws -> URL? {
        let panel = NSSavePanel.makeTextPanel(suggestedName: suggestedName)
        guard await panel.beginSheetModal(for: window) == .OK,
              let url = panel.url else {
            return nil
        }
        try writeText(text,
                      to: url)
        return url
    }

    static func writeText(
        _ text: String,
        to url: URL
    ) throws {
        guard url.isFileURL else {
            throw CocoaError(.fileWriteUnsupportedScheme)
        }
        try text.write(to: url,
                       atomically: true,
                       encoding: .utf8)
    }

    @MainActor
    public static func reveal(_ url: URL) throws {
        let file = try info(for: url)
        NSWorkspace.shared.activateFileViewerSelecting([file.url])
    }
}

private extension NSOpenPanel {

    static func makeSingleFilePanel() -> NSOpenPanel {
        let panel = NSOpenPanel()
        panel.canChooseFiles = true
        panel.canChooseDirectories = false
        panel.allowsMultipleSelection = false
        return panel
    }
}

private extension NSSavePanel {

    static func makeTextPanel(suggestedName: String) -> NSSavePanel {
        let panel = NSSavePanel()
        panel.allowedContentTypes = [.plainText]
        panel.nameFieldStringValue = suggestedName
        return panel
    }
}
