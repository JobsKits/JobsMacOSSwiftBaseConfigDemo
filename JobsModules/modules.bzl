"""本仓的桌面模块，宿主和 XCTest 复用同一份清单。"""

MODULES = [
    "JobsMacFiles",
    "JobsMacPasteboard",
    "JobsMacPreferences",
    "JobsMacStatusItem",
    "JobsMacWindow",
]

MODULE_DEPS = ["//JobsModules:" + name for name in MODULES]
