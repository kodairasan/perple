//
//  SettingsView.swift
//  perple
//

import SwiftUI
import KeyboardShortcuts

struct SettingsView: View {
	var body: some View {
		Form {
			Section {
				KeyboardShortcuts.Recorder("Perplexity を前面表示:", name: .togglePerplexity)
			} footer: {
				Text("ショートカットが効かない場合は、システム設定 → プライバシーとセキュリティ → 入力監視でこのアプリを許可してください。")
					.font(.caption)
					.foregroundStyle(.secondary)
			}
		}
		.formStyle(.grouped)
		.frame(width: 420)
		.padding()
	}
}
