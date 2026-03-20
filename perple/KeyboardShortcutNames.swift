//
//  KeyboardShortcutNames.swift
//  perple
//

import AppKit
import KeyboardShortcuts

extension KeyboardShortcuts.Name {
	static let togglePerplexity = Self(
		"togglePerplexity",
		default: KeyboardShortcuts.Shortcut(.p, modifiers: [.control, .option])
	)
}
