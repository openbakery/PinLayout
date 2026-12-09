//
//  ConstraintsManager.swift
//  PinLayout
//
//  Created by René Pirringer on 09.12.26.
//  Copyright © 2026 org.openbakery. All rights reserved.
//

@MainActor
open class ConstraintsManager<T: Hashable> {
	
	public init() {
		self.constraints = [:]
	}

	private var constraints: [T: [NSLayoutConstraint]]
	
	open func add(_ identifier: T, closure: () -> [NSLayoutConstraint]) {
		NSLayoutConstraint.deactivate(constraints.values.flatMap { $0 })
		self.constraints[identifier] = closure()
	}
	
	open func constraints(_ identifier: T) -> [NSLayoutConstraint]? {
		return self.constraints[identifier]
	}

	open func isActive(_ identifier: T) {
		NSLayoutConstraint.deactivate(constraints.values.flatMap { $0 })
		self.constraints[identifier]?.isActive = true
	}
}
