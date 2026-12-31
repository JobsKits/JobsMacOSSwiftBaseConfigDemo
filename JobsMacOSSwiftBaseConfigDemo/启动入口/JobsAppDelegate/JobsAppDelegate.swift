//
//  JobsAppDelegate.swift
//  JobsMacOSSwift
//
//  Created by Jobs on 2026年12月31日，星期四.
//

import AppKit

@main
@MainActor
final class JobsAppDelegate: NSObject,
                             NSApplicationDelegate {

    private let lab = JobsLabView()
    private lazy var window = NSWindow.make(content: lab)
        .byTitle("JobsMacOSSwift")
        .byCenter()

    static func main() {
        let application = NSApplication.shared
        let delegate = JobsAppDelegate()
        application.delegate = delegate
        application.setActivationPolicy(.regular)
        withExtendedLifetime(delegate) {
            application.run()
        }
    }

    func applicationDidFinishLaunching(_ notification: Notification) {
        lab.attach(to: window)
        window.makeKeyAndOrderFront(nil)
        NSApp.activate(ignoringOtherApps: true)
    }

    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool {
        return true
    }

    func applicationShouldHandleReopen(
        _ sender: NSApplication,
        hasVisibleWindows flag: Bool
    ) -> Bool {
        window.deminiaturize(nil)
        window.makeKeyAndOrderFront(nil)
        return false
    }
}

private extension NSWindow {

    static func make(content: NSView) -> NSWindow {
        let frame = CGRect(x: 0,
                           y: 0,
                           width: 980,
                           height: 640)
        let window = NSWindow(contentRect: frame,
                              styleMask: [.titled,
                                          .closable,
                                          .miniaturizable,
                                          .resizable],
                              backing: .buffered,
                              defer: false)
        window.isReleasedWhenClosed = false
        window.contentMinSize = CGSize(width: 790,
                                       height: 550)
        window.contentView = content
        return window
    }

    func byTitle(_ value: String) -> Self {
        title = value
        return self
    }

    func byCenter() -> Self {
        center()
        return self
    }
}
