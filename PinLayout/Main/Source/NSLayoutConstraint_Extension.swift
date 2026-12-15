//
// Created by René Pirringer.
// Copyright (c) 2022 org.openbakery. All rights reserved.
//

import Foundation
import UIKit

extension NSLayoutConstraint.Attribute {
	func constantValue(_ value: CGFloat) -> CGFloat {
		switch self {
		case .trailing, .bottom:
			return -value
		default:
			return value
		}
	}
	
	
	var invert: NSLayoutConstraint.Attribute {
			return switch self {
				case .top: .bottom
				case .bottom: .top
				case .right: .left
				case .left: .right
				case .leading: .trailing
				case .trailing: .leading
				case .firstBaseline: .lastBaseline
				case .lastBaseline: .firstBaseline
			default: self
		}
	
	}
}

public extension Array where Element == NSLayoutConstraint {

	@MainActor
	var isActive: Bool {
		get {
			allSatisfy { $0.isActive }
		}
		set {
			self.forEach { $0.isActive = newValue }
		}
	}
	
}

