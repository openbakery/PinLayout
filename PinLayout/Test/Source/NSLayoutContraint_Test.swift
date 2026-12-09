//
//  NSLayoutContraint_Test.swift
//  PinLayout
//
//  Created by René Pirringer on 09.12.26.
//  Copyright © 2026 org.openbakery. All rights reserved.
//

import Foundation
import UIKit
import Testing
import Hamcrest
import HamcrestSwiftTesting
@testable import PinLayout

@MainActor
class NSLayoutContraint_Test {
	
	init() async throws {
		view = UIView()
		childView = UIView()
		view.addSubview(childView)
	}

	let view: UIView
	let childView: UIView

	@Test
	func `constraints are active`() {
		let constraints = childView.layout.fill().constraints
		
		// then
		assertThat(constraints.isActive, equalTo(true))
	}
	
	@Test
	func `constraints are not active when on is inactive`() {
		let constraints = childView.layout.fill().constraints
		
		// when
		constraints.last?.isActive = false
		
		// then
		assertThat(constraints.isActive, equalTo(false))
	}
	
	
	@Test
	func `constraints are disabled and enabled again`() {
		var constraints = childView.layout.fill().constraints
		
		// when
		constraints.isActive = false
		
		// then
		assertThat(constraints.allSatisfy { !$0.isActive }, equalTo(true))
		
		// when
		constraints.isActive = true
		
		// then
		assertThat(constraints.allSatisfy { $0.isActive }, equalTo(true))
	}
}
