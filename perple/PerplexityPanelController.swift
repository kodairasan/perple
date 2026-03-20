//
//  PerplexityPanelController.swift
//  perple
//

import AppKit
import WebKit

@MainActor
final class PerplexityPanelController {
	static let shared = PerplexityPanelController()

	private static let perplexityURL = URL(string: "https://www.perplexity.ai/")!

	private var panel: NSPanel?
	private var webView: WKWebView?

	private init() {}

	func show() {
		if panel == nil {
			createPanel()
		}
		guard let panel else { return }
		NSApp.activate(ignoringOtherApps: true)
		panel.makeKeyAndOrderFront(nil)
	}

	/// 前面表示中なら閉じ、それ以外なら `show()` と同じく開く（グローバルショートカット用）。
	func toggle() {
		if panel == nil {
			show()
			return
		}
		guard let panel else { return }
		if panel.isVisible {
			panel.orderOut(nil)
		} else {
			show()
		}
	}

	private func createPanel() {
		let contentSize = NSSize(width: 900, height: 700)
		let styleMask: NSWindow.StyleMask = [.titled, .closable, .miniaturizable, .resizable, .fullSizeContentView]

		let panel = NSPanel(
			contentRect: NSRect(origin: .zero, size: contentSize),
			styleMask: styleMask,
			backing: .buffered,
			defer: false
		)
		panel.title = "Perplexity"
		panel.level = .floating
		panel.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary]
		panel.isFloatingPanel = true
		panel.hidesOnDeactivate = false
		panel.isReleasedWhenClosed = false
		panel.setContentSize(contentSize)

		let webView = WKWebView(frame: NSRect(origin: .zero, size: contentSize))
		webView.autoresizingMask = [.width, .height]
		webView.load(URLRequest(url: Self.perplexityURL))

		panel.contentView = webView
		panel.center()

		self.panel = panel
		self.webView = webView
	}
}
