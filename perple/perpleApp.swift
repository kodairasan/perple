//
//  perpleApp.swift
//  perple
//

import SwiftUI

@main
struct perpleApp: App {
	@NSApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate

	var body: some Scene {
		MenuBarExtra {
			Button("Perplexity を開く") {
				PerplexityPanelController.shared.show()
			}

			SettingsLink {
				Text("設定…")
			}

			Divider()

			Button("終了") {
				NSApplication.shared.terminate(nil)
			}
		} label: {
			Text("P")
				.font(.system(size: 13, weight: .semibold, design: .rounded))
		}

		Settings {
			SettingsView()
		}
	}
}
