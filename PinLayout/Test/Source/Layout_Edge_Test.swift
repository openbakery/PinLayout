//
//  Layout_Edge_TEst.swift
//  PinLayout
//
//  Created by René Pirringer on 15.12.26.
//  Copyright © 2026 org.openbakery. All rights reserved.
//

import Testing
import Hamcrest
import HamcrestSwiftTesting

@testable import PinLayout

struct Layout_Edge_Test {
	
	@Test func `invert edge`() {
		
		assertThat(Layout.Edge.left.invert, equalTo(.right))
		assertThat(Layout.Edge.right.invert, equalTo(.left))
		assertThat(Layout.Edge.top.invert, equalTo(.bottom))
		assertThat(Layout.Edge.bottom.invert, equalTo(.top))
		assertThat(Layout.Edge.leading.invert, equalTo(.trailing))
		assertThat(Layout.Edge.trailing.invert, equalTo(.leading))
		assertThat(Layout.Edge.firstBaseline.invert, equalTo(.lastBaseline))
		assertThat(Layout.Edge.lastBaseline.invert, equalTo(.firstBaseline))
		assertThat(Layout.Edge.leadingSafeArea.invert, equalTo(.trailingSafeArea))
		assertThat(Layout.Edge.trailingSafeArea.invert, equalTo(.leadingSafeArea))
		assertThat(Layout.Edge.leadingReadable.invert, equalTo(.trailingReadable))
		assertThat(Layout.Edge.trailingReadable.invert, equalTo(.leadingReadable))
		assertThat(Layout.Edge.topSafeArea.invert, equalTo(.bottomSafeArea))
		assertThat(Layout.Edge.bottomSafeArea.invert, equalTo(.topSafeArea))

	}
	
	@Test func `edge to attribute`() {
		assertThat(Layout.Edge.left.attribute, equalTo(.left))
		assertThat(Layout.Edge.right.attribute, equalTo(.right))
		assertThat(Layout.Edge.top.attribute, equalTo(.top))
		assertThat(Layout.Edge.bottom.attribute, equalTo(.bottom))
		assertThat(Layout.Edge.leading.attribute, equalTo(.leading))
		assertThat(Layout.Edge.trailing.attribute, equalTo(.trailing))
		assertThat(Layout.Edge.firstBaseline.attribute, equalTo(.firstBaseline))
		assertThat(Layout.Edge.lastBaseline.attribute, equalTo(.lastBaseline))
		assertThat(Layout.Edge.leadingSafeArea.attribute, equalTo(.leading))
		assertThat(Layout.Edge.trailingSafeArea.attribute, equalTo(.trailing))
		assertThat(Layout.Edge.leadingReadable.attribute, equalTo(.leading))
		assertThat(Layout.Edge.trailingReadable.attribute, equalTo(.trailing))
		assertThat(Layout.Edge.topSafeArea.attribute, equalTo(.top))
		assertThat(Layout.Edge.bottomSafeArea.attribute, equalTo(.bottom))
	}
	
	
	@Test func `invert attribute`() {
		assertThat(NSLayoutConstraint.Attribute.left.invert, equalTo(.right))
		assertThat(NSLayoutConstraint.Attribute.right.invert, equalTo(.left))
		assertThat(NSLayoutConstraint.Attribute.top.invert, equalTo(.bottom))
		assertThat(NSLayoutConstraint.Attribute.bottom.invert, equalTo(.top))
		assertThat(NSLayoutConstraint.Attribute.leading.invert, equalTo(.trailing))
		assertThat(NSLayoutConstraint.Attribute.trailing.invert, equalTo(.leading))
		assertThat(NSLayoutConstraint.Attribute.firstBaseline.invert, equalTo(.lastBaseline))
		assertThat(NSLayoutConstraint.Attribute.lastBaseline.invert, equalTo(.firstBaseline))
	}
}
