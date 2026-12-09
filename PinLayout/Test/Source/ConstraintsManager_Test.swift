//
//  ConstraintsManager_Test.swift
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
class ConstraintsManager_Test {
	
	init() async throws {
		view = UIView()
		childView = UIView()
		view.addSubview(childView)
	}
	
	let view: UIView
	let childView: UIView
	
	
	enum Constraints: Identifiable {
		case foo, bar, baz
		
		var id: Self { self }
	}
	
	@Test
	func instance() {
		let manager = ConstraintsManager<Constraints>()
		
		// then
		assertThat(manager, present())
	}
	
	@Test
	func `instance with string identifier`() {
		let manager = ConstraintsManager<String>()
		
		// then
		assertThat(manager, present())
	}
	
	@Test func `add with empty array adds nothing`() async throws {
		// given
		let manager = ConstraintsManager<Constraints>()
		
		// when
		manager.add(.foo) {
			return []
		}
		
		// then
		assertThat(manager.constraints(.foo), presentAnd(equalTo([])))
	}
	
	@Test func `add with constraints returns constraints`() async throws {
		// given
		let manager = ConstraintsManager<Constraints>()
		
		// when
		manager.add(.foo) {
			childView.layout.fill().constraints
		}
		
		// then
		assertThat(manager.constraints(.foo), presentAnd(hasCount(4)))
		assertThat(manager.constraints(.foo)?.isActive, presentAnd(equalTo(true)))
	}
	
	@Test func `add second disabled the first`() async throws {
		// given
		let manager = ConstraintsManager<Constraints>()
		
		// when
		manager.add(.foo) {
			childView.layout.fill().constraints
		}
		manager.add(.bar) {
			childView.layout.center().constraints
		}
		
		// then
		assertThat(manager.constraints(.foo), presentAnd(hasCount(4)))
		assertThat(manager.constraints(.foo)?.isActive, presentAnd(equalTo(false)))
		assertThat(manager.constraints(.bar), presentAnd(hasCount(2)))
		assertThat(manager.constraints(.bar)?.isActive, presentAnd(equalTo(true)))
	}
	
	@Test func `add third and only third is active`() async throws {
		// given
		let manager = ConstraintsManager<Constraints>()
		
		// when
		manager.add(.foo) {
			childView.layout.fill().constraints
		}
		manager.add(.bar) {
			childView.layout.center().constraints
		}
		manager.add(.baz) {
			childView.layout.pin(.left, .right, .top).constraints
		}
		
		// then
		assertThat(manager.constraints(.foo), presentAnd(hasCount(4)))
		assertThat(manager.constraints(.foo)?.isActive, presentAnd(equalTo(false)))
		assertThat(manager.constraints(.bar), presentAnd(hasCount(2)))
		assertThat(manager.constraints(.bar)?.isActive, presentAnd(equalTo(false)))
		assertThat(manager.constraints(.baz), presentAnd(hasCount(3)))
		assertThat(manager.constraints(.baz)?.isActive, presentAnd(equalTo(true)))
	}
	
	
	@Test func `add third and enable first`() async throws {
		// given
		let manager = ConstraintsManager<Constraints>()
		manager.add(.foo) { childView.layout.fill().constraints }
		manager.add(.bar) { childView.layout.center().constraints }
		manager.add(.baz) { childView.layout.pin(.left, .right, .top).constraints }
		
		// when
		manager.isActive(.foo)
		
		// then
		assertThat(manager.constraints(.foo)?.isActive, presentAnd(equalTo(true)))
		assertThat(manager.constraints(.bar)?.isActive, presentAnd(equalTo(false)))
		assertThat(manager.constraints(.baz)?.isActive, presentAnd(equalTo(false)))
		
		// when
		manager.isActive(.bar)
		
		// then
		assertThat(manager.constraints(.foo)?.isActive, presentAnd(equalTo(false)))
		assertThat(manager.constraints(.bar)?.isActive, presentAnd(equalTo(true)))
		assertThat(manager.constraints(.baz)?.isActive, presentAnd(equalTo(false)))
	}
	
	@Test func `add with recorder`() async throws {
		// given
		let manager = ConstraintsManager<Constraints>()
		
		// when
		manager.add(.foo) { recorder in
			childView.layout(recorder: recorder).fill()
		}
		
		// then
		assertThat(manager.constraints(.foo), presentAnd(hasCount(4)))
	}
		
}
