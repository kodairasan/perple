//
//  AppDelegate.swift
//  perple
//

import AppKit
import KeyboardShortcuts

final class AppDelegate: NSObject, NSApplicationDelegate {
	func applicationDidFinishLaunching(_ notification: Notification) {
		NSApp.setActivationPolicy(.accessory)

		KeyboardShortcuts.onKeyUp(for: .togglePerplexity) {
			Task { @MainActor in
				PerplexityPanelController.shared.toggle()
			}
		}
	}
}
