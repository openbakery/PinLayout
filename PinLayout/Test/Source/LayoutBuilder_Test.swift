//
// Created by René Pirringer.
// Copyright (c) 2022 org.openbakery. All rights reserved.
//

import Foundation
import UIKit
import Testing
import Hamcrest
import HamcrestSwiftTesting
@testable import PinLayout

class LayoutBuilder_Test: BaseTestCase {


	@Test func pin_to_edge() {
		let superView = UIView()
		superView.addSubview(view)
		superView.addSubview(toView)

		// when
		view.layout.pin(.top, to: toView)

		// then
		assertThat(superView.constraints, presentAnd(hasCount(1)))
		self.checkConstraintWithInverse(.top, onView: superView)
	}


	func testPinEdgeTop() {
		toView.addSubview(view)

		// when
		view.layout.pin(.top, to: toView)

		// then
		assertThat(toView.constraints, hasCount(1))
		self.checkConstraint(.top)
	}

	func testPinEdgeBottom() {
		toView.addSubview(view)

		// when
		view.layout.pin(.bottom, to: toView)

		// the
		assertThat(toView.constraints, hasCount(1))
		self.checkConstraint(.bottom)
	}


	func testPinEdgeLeft() {
		toView.addSubview(view)

		// when
		view.layout.pin(.left, to: toView)

		// then
		assertThat(toView.constraints, hasCount(1))
		self.checkConstraint(.left)
	}


	func testPinToAllEdges() {
		toView.addSubview(view)

		// when
		view.layout.fill()

		// then
		assertThat(toView.constraints, hasCount(4))
		self.checkConstraint(.top)
		self.checkConstraint(.bottom)
		self.checkConstraint(.leading)
		self.checkConstraint(.trailing)
	}


	func testPinEdgeBaseLineTop() {
		toView.addSubview(view)

		// when
		view.layout.pin(.firstBaseline, to: toView)

		// then
		assertThat(toView.constraints, hasCount(1))
		self.checkConstraintWithFirstAttribute(.firstBaseline, andSecond: .top)
	}

	func testPinEdgeBaseLineBottom() {
		toView.addSubview(view)

		// thwn
		view.layout.pin(.lastBaseline, to: toView)

		// then
		assertThat(toView.constraints, hasCount(1))
		let constraint = constraintAtIndex(0, ofView: toView)

		assertThat(constraint.constant, equalTo(0))
		assertThat(constraint.firstAttribute, equalTo(.bottom))
		assertThat(constraint.secondAttribute, equalTo(.lastBaseline))

		assertThatFirstItemOf(constraint, equalToView: view.superview!)
		assertThatSecondItemOf(constraint, equalToView: view)
	}


	func testMinHeight() {
		toView.addSubview(view)

		// when
		let constraints = view.layout.minHeight(44.0).constraints

		// then
		assertThat(view.constraints, hasCount(1))
		assertThat(constraints, hasCount(1))

		let constraint = constraintAtIndex(0, ofView: view)
		assertThat(constraint.constant, equalTo(44.0))
		assertThat(constraint.firstAttribute, equalTo(.height))
		assertThat(constraint.secondAttribute, equalTo(.notAnAttribute))

		assertThatFirstItemOf(constraint, equalToView: view)
		assertThat(constraint.secondItem, nilValue())

		assertThat(constraint.relation, equalTo(.greaterThanOrEqual))
	}

	func testMinWidth() {
		toView.addSubview(view)

		// when
		let constraints = view.layout.minWidth(144.0).constraints

		// then
		assertThat(view.constraints, hasCount(1))
		assertThat(constraints, hasCount(1))

		let constraint = constraintAtIndex(0, ofView: view)
		assertThat(constraint.constant, equalTo(144.0))
		assertThat(constraint.firstAttribute, equalTo(.width))
		assertThat(constraint.secondAttribute, equalTo(.notAnAttribute))

		assertThatFirstItemOf(constraint, equalToView: view)
		assertThat(constraint.secondItem, nilValue())

		assertThat(constraint.relation, equalTo(.greaterThanOrEqual))
	}


	func testHeight() {
		toView.addSubview(view)

		// when
		view.layout.height(44)

		// then
		assertThat(view.constraints, hasCount(1))

		let constraint = constraintAtIndex(0, ofView: view)
		assertThat(constraint.constant, equalTo(44.0))
		assertThat(constraint.firstAttribute, equalTo(.height))
		assertThat(constraint.secondAttribute, equalTo(.notAnAttribute))
		assertThatFirstItemOf(constraint, equalToView: view)
		assertThat(constraint.secondItem, nilValue())
		assertThat(constraint.relation, equalTo(.equal))
	}

	@Test func height_with_priority() {
		toView.addSubview(view)

		// when
		view.layout.height(44, priority: .defaultLow)

		// then
		assertThat(view.constraints, hasCount(1))

		let constraint = constraintAtIndex(0, ofView: view)
		assertThat(constraint.priority, equalTo(.defaultLow))
	}

	func testWidth() {
		toView.addSubview(view)

		// when
		let constraints = view.layout.width(144).constraints

		// then
		assertThat(view.constraints, hasCount(1))
		assertThat(constraints, hasCount(1))

		let constraint = constraintAtIndex(0, ofView: view)
		assertThat(constraint.constant, equalTo(144.0))
		assertThat(constraint.firstAttribute, equalTo(.width))
		assertThat(constraint.secondAttribute, equalTo(.notAnAttribute))

		assertThatFirstItemOf(constraint, equalToView: view)
		assertThat(constraint.secondItem, nilValue())

		assertThat(constraint.relation, equalTo(.equal))
	}

	@Test func width_with_priority() {
		toView.addSubview(view)

		// when
		view.layout.width(44, priority: .defaultLow)

		// then
		assertThat(view.constraints, hasCount(1))

		let constraint = constraintAtIndex(0, ofView: view)
		assertThat(constraint.priority, equalTo(.defaultLow))
	}

	@Test func view_is_horizontal_center() {
		let superview = UIView()
		superview.addSubview(view)

		let constraint = view.layout.centerX().constraints.first

		// then
		assertThat(constraint, present())
		assertThat(constraint?.firstAttribute, equalTo(.centerX))
		assertThat(constraint?.firstItem, presentAnd(instanceOf(UIView.self, and: equalTo(view))))
		assertThat(constraint?.secondAttribute, presentAnd(equalTo(.centerX)))
		assertThat(constraint?.secondItem, presentAnd(instanceOf(UIView.self, and: equalTo(superview))))
		assertThat(constraint?.constant, presentAnd(equalTo(0)))
		assertThat(constraint?.isActive, presentAnd(equalTo(true)))
		assertThat(view.translatesAutoresizingMaskIntoConstraints, equalTo(false))
	}


	@Test func view_is_horizontal_center_with_offset() {
		let superview = UIView()
		superview.addSubview(view)

		let constraint = view.layout.centerX(offset: 20).constraints.first

		// then
		assertThat(constraint, present())
		assertThat(constraint?.constant, presentAnd(equalTo(20)))
	}

	@Test func view_is_horizontal_center_with_priority() {
		let superview = UIView()
		superview.addSubview(view)

		let constraint = view.layout.centerX(priority: .defaultLow).constraints.first

		// then
		assertThat(constraint, present())
		assertThat(constraint?.priority, presentAnd(equalTo(.defaultLow)))
	}

	@Test func view_is_horizontal_center_with_other_view() {
		let superview = UIView()
		let other = UIView()
		superview.addSubview(view)
		superview.addSubview(other)

		let constraint = view.layout.centerX(to: other).constraints.first

		// then
		assertThat(constraint, present())
		assertThat(constraint?.firstAttribute, equalTo(.centerX))
		assertThat(constraint?.firstItem, presentAnd(instanceOf(UIView.self, and: equalTo(view))))
		assertThat(constraint?.secondAttribute, presentAnd(equalTo(.centerX)))
		assertThat(constraint?.secondItem, presentAnd(instanceOf(UIView.self, and: equalTo(other))))
		assertThat(constraint?.constant, presentAnd(equalTo(0)))
		assertThat(constraint?.isActive, presentAnd(equalTo(true)))
		assertThat(view.translatesAutoresizingMaskIntoConstraints, equalTo(false))
	}

	// MARK: center Y
	@Test func view_is_vertical_center() {
		let superview = UIView()
		superview.addSubview(view)

		let constraint = view.layout.centerY().constraints.first

		// then
		assertThat(constraint, present())
		assertThat(constraint?.firstAttribute, equalTo(.centerY))
		assertThat(constraint?.firstItem, presentAnd(instanceOf(UIView.self, and: equalTo(view))))
		assertThat(constraint?.secondAttribute, presentAnd(equalTo(.centerY)))
		assertThat(constraint?.secondItem, presentAnd(instanceOf(UIView.self, and: equalTo(superview))))
		assertThat(constraint?.constant, presentAnd(equalTo(0)))
		assertThat(constraint?.isActive, presentAnd(equalTo(true)))
		assertThat(view.translatesAutoresizingMaskIntoConstraints, equalTo(false))
	}


	@Test func view_is_vertical_center_with_offset() {
		let superview = UIView()
		superview.addSubview(view)

		// when
		let constraint = view.layout.centerY(offset: 20).constraints.first

		// then
		assertThat(constraint, present())
		assertThat(constraint?.constant, presentAnd(equalTo(20)))
	}

	@Test func view_is_vertical_center_with_priority() {
		let superview = UIView()
		superview.addSubview(view)

		let constraint = view.layout.centerY(priority: .defaultLow).constraints.first

		// then
		assertThat(constraint, present())
		assertThat(constraint?.priority, presentAnd(equalTo(.defaultLow)))
	}

	@Test func view_is_vertical_center_with_other_view() {
		let superview = UIView()
		let other = UIView()
		superview.addSubview(view)
		superview.addSubview(other)

		// when
		let constraint = view.layout.centerY(to: other).constraints.first

		// then
		assertThat(constraint, present())
		assertThat(constraint?.firstAttribute, equalTo(.centerY))
		assertThat(constraint?.firstItem, presentAnd(instanceOf(UIView.self, and: equalTo(view))))
		assertThat(constraint?.secondAttribute, presentAnd(equalTo(.centerY)))
		assertThat(constraint?.secondItem, presentAnd(instanceOf(UIView.self, and: equalTo(other))))
		assertThat(constraint?.constant, presentAnd(equalTo(0)))
		assertThat(constraint?.isActive, presentAnd(equalTo(true)))
		assertThat(view.translatesAutoresizingMaskIntoConstraints, equalTo(false))
	}


	// MARK: - safeCenter

	@Test func saveArea_center() {
		let superview = UIView()
		superview.addSubview(view)

		// when
		let constraints = view.layout.center().constraints

		// then
		assertThat(constraints, hasCount(2))
		assertThat(constraints.first?.firstAttribute, equalTo(.centerX))
		assertThat(constraints.last?.firstAttribute, equalTo(.centerY))

		assertThat(constraints.first?.secondItem, presentAnd(instanceOf(UIView.self, and: equalTo(superview))))
		assertThat(constraints.last?.secondItem, presentAnd(instanceOf(UIView.self, and: equalTo(superview))))
	}


	@Test func center_to_other() {
		let superview = UIView()
		let other = UIView()
		superview.addSubview(view)
		superview.addSubview(other)

		let constraints = view.layout.center(to: other).constraints

		// then
		assertThat(constraints, hasCount(2))
		assertThat(constraints.first?.firstAttribute, equalTo(.centerX))
		assertThat(constraints.last?.firstAttribute, equalTo(.centerY))

		assertThat(constraints.first?.secondItem, presentAnd(instanceOfAnd(equalTo(other))))
		assertThat(constraints.last?.secondItem, presentAnd(instanceOfAnd(equalTo(other))))
	}


	func testTwoViewWithSameWidth() {
		let secondView = UIView()
		toView.addSubview(view)
		toView.addSubview(secondView)

		// when
		view.layout.equalWidth(with: secondView)

		// then
		assertThat(toView.constraints, hasCount(1))
		if (toView.constraints.count > 0) {
			let constraint = constraintAtIndex(0, ofView: toView)
			assertThat(constraint.constant, equalTo(0.0))
			assertThat(constraint.firstAttribute, equalTo(.width))
			assertThat(constraint.secondAttribute, equalTo(.width))

			assertThatFirstItemOf(constraint, equalToView: view)
			assertThatSecondItemOf(constraint, equalToView: secondView)
		}

	}

	func testTwoViewWithSameHeight() {
		let secondView = UIView()
		toView.addSubview(view)
		toView.addSubview(secondView)

		// when
		view.layout.equalHeight(with: secondView)

		assertThat(toView.constraints, hasCount(1))
		if (toView.constraints.count > 0) {
			let constraint = constraintAtIndex(0, ofView: toView)
			assertThat(constraint.constant, equalTo(0.0))
			assertThat(constraint.firstAttribute, equalTo(.height))
			assertThat(constraint.secondAttribute, equalTo(.height))

			assertThatFirstItemOf(constraint, equalToView: view)
			assertThatSecondItemOf(constraint, equalToView: secondView)
		}

	}

	func testTwoViewWithSameHeightWithPriority() {
		let secondView = UIView()
		toView.addSubview(view)
		toView.addSubview(secondView)

		// when
		view.layout.equalHeight(with: secondView, priority: UILayoutPriority(rawValue: 100))

		assertThat(toView.constraints, hasCount(1))
		if (toView.constraints.count > 0) {
			let constraint = constraintAtIndex(0, ofView: toView)
			assertThat(constraint.priority.rawValue, equalTo(100))
			assertThat(constraint.multiplier, equalTo(1.0))
		}

	}

	func testViewsHaveSameHeight() {
		let secondView = UIView()
		toView.addSubview(view)
		toView.addSubview(secondView)


		// when
		view.layout.equalHeight(with: secondView)

		assertThat(toView.constraints, hasCount(1))
		if (toView.constraints.count > 0) {
			let constraint = constraintAtIndex(0, ofView: toView)
			assertThat(constraint.constant, equalTo(0.0))
			assertThat(constraint.firstAttribute, equalTo(.height))
			assertThat(constraint.secondAttribute, equalTo(.height))

			assertThatFirstItemOf(constraint, equalToView: view)
			assertThatSecondItemOf(constraint, equalToView: secondView)
		}
	}

	func testViewsHaveSameHeightWithPriority() {
		let secondView = UIView()
		toView.addSubview(view)
		toView.addSubview(secondView)

		// when
		view.layout.equalHeight(with: secondView, priority: UILayoutPriority(rawValue: 101))

		// then
		assertThat(toView.constraints, hasCount(1))
		if (toView.constraints.count > 0) {
			let constraint = constraintAtIndex(0, ofView: toView)
			assertThat(constraint.priority.rawValue, equalTo(101))
		}
	}


	func testViewsHaveSameWidth() {
		let secondView = UIView()
		toView.addSubview(view)
		toView.addSubview(secondView)

		// when
		view.layout.equalWidth(with: secondView)

		assertThat(toView.constraints, hasCount(1))
		if (toView.constraints.count > 0) {
			let constraint = constraintAtIndex(0, ofView: toView)
			assertThat(constraint.constant, equalTo(0.0))
			assertThat(constraint.firstAttribute, equalTo(.width))
			assertThat(constraint.secondAttribute, equalTo(.width))

			assertThatFirstItemOf(constraint, equalToView: view)
			assertThatSecondItemOf(constraint, equalToView: secondView)
		}
	}

	func testViewsHaveSameWidthWithPriority() {
		let secondView = UIView()
		toView.addSubview(view)
		toView.addSubview(secondView)

		// when
		view.layout.equalWidth(with: secondView, priority: UILayoutPriority(rawValue: 101))

		// then
		assertThat(toView.constraints, hasCount(1))
		if (toView.constraints.count > 0) {
			let constraint = constraintAtIndex(0, ofView: toView)
			assertThat(constraint.priority.rawValue, equalTo(101))
		}
	}

	func testFindConstraint() {
		toView.addSubview(view)

		pinLayout.setHeight(of: view, to: 44.0)
		pinLayout.setWidth(of: view, to: 44.0)

		// when
		let constraint = view.layout.findConstraint(attribute: .height)

		// then
		assertThat(constraint, present())
		if let constraintUnwrapped = constraint {
			assertThat(constraintUnwrapped.firstAttribute, equalTo(.height))
			assertThat(constraintUnwrapped.secondAttribute, equalTo(.notAnAttribute))
			assertThat(constraintUnwrapped.constant, equalTo(44.0))
		}
	}

	@Test func pinView_to_bottom_with_relation() {
		//given
		toView.addSubview(view)

		// when
		let constraint = view.layout.pin(.bottom, relatedBy: .greaterThanOrEqual).constraints.first

		// then
		assertThat(constraint?.relation, presentAnd(equalTo(.greaterThanOrEqual)))
	}


	@Test func remove_height_constraint_should_remove_it() {
		// given
		toView.addSubview(view)
		pinLayout.setHeight(of: view, to: 44.0)
		assertThat(view.constraints, hasCount(1))

		// when
		view.layout.removeAllConstraints()

		// then
		assertThat(view.constraints, hasCount(0))
	}

	@Test func remove_pin_constraints_should_remove_it() {
		toView.addSubview(view)
		pinLayout.pinToAllEdges(view: view)
		assertThat(toView.constraints, hasCount(4))

		// when
		view.layout.removeAllConstraints()

		// then
		assertThat(toView.constraints, hasCount(0))
	}


	@Test func pin_leading_with_safeGuide() {
		toView.addSubview(view)

		// when
		view.layout.pin(.leadingSafeArea)

		// then
		assertThat(view, isPinnedToSafeAreaAnchor(.leading))
		assertThat(view, not(isPinned(.leading)))
	}

	@available(iOS 11, *)
	@Test func pin_leading_with_safeGuide_and_gap() {
		toView.addSubview(view)

		// when
		view.layout.pin(.leadingSafeArea, gap: 200)

		// then
		assertThat(view, isPinnedToSafeAreaAnchor(.leading, gap: 200))
		assertThat(view, not(isPinned(.leading)))
	}

	@Test func pin_trailing_with_safeGuide() {
		toView.addSubview(view)

		// when
		view.layout.pin(.trailingSafeArea)

		// then
		assertThat(view, isPinnedToSafeAreaAnchor(.trailing))
		assertThat(view, not(isPinned(.trailing)))
	}


	@Test func pin_trailing_with_gap() {
		toView.addSubview(view)

		// when
		view.layout.pin(.trailing, gap: .cellMargin)

		// then
		let constraint = toView.constraints.first
		assertThat(constraint?.constant, presentAnd(equalTo(Layout.Defaults.cellMargin.value)))
	}

	@Test func pin_top_with_safeGuide() {
		toView.addSubview(view)

		// when
		view.layout.pin(.topSafeArea)

		// then
		assertThat(view, isPinnedToSafeAreaAnchor(.top))
		assertThat(view, not(isPinned(.top)))
	}

	@Test func pin_bottom_with_safeGuide() {
		toView.addSubview(view)

		// when
		view.layout.pin(.bottomSafeArea)

		// then
		assertThat(view, isPinnedToSafeAreaAnchor(.bottom))
		assertThat(view, not(isPinned(.bottom)))
	}


	@Test func align_views_to_top() {
		let superView = UIView()

		superView.addSubview(view)
		superView.addSubview(toView)

		// when
		view.layout.align(with: toView, to: .top)

		// then
		let constraint = constraintAtIndex(0, ofView: superView)
		assertThat(constraint.constant, equalTo(0.0))
		assertThat(constraint.firstAttribute, equalTo(.top))
		assertThat(constraint.secondAttribute, equalTo(.top))

		assertThatFirstItemOf(constraint, equalToView: view)
		assertThatSecondItemOf(constraint, equalToView: toView)

		assertThat(constraint.relation, equalTo(.equal))

	}

	@Test func align_views_to_left() {
		let superView = UIView()

		superView.addSubview(view)
		superView.addSubview(toView)

		// when
		view.layout.align(with: toView, to: .left)

		// then
		let constraint = constraintAtIndex(0, ofView: superView)
		assertThat(constraint.constant, equalTo(0.0))
		assertThat(constraint.firstAttribute, equalTo(.left))
		assertThat(constraint.secondAttribute, equalTo(.left))

		assertThatFirstItemOf(constraint, equalToView: view)
		assertThatSecondItemOf(constraint, equalToView: toView)

		assertThat(constraint.relation, equalTo(.equal))

	}

	@Test func align_views_to_trailing_with_gap() {
		let superView = UIView()
		superView.addSubview(view)
		superView.addSubview(toView)

		// when
		view.layout.align(with: toView, to: .trailing, gap: 100)

		// then

		let constraint = constraintAtIndex(0, ofView: superView)
		assertThat(constraint.firstAttribute, equalTo(.trailing))
		assertThat(constraint.secondAttribute, equalTo(.trailing))
		assertThatFirstItemOf(constraint, equalToView: view)
		assertThatSecondItemOf(constraint, equalToView: toView)
		assertThat(constraint.constant, equalTo(100))
		assertThat(constraint.relation, equalTo(.equal))
	}


	@Test func is_pinned_to_view_with_gap() {
		let superView = UIView()
		superView.addSubview(view)
		superView.addSubview(toView)

		// when
		view.layout.pin(.top, to: toView, gap: 10)

		// then
		assertThat(view, isPinned(.top, toView: toView, gap: 10))
	}

	@Test func is_pinned_to_view_with_gap_matcher() {
		let superView = UIView()
		superView.addSubview(view)
		superView.addSubview(toView)

		// when
		let constraint = view.layout.pin(.top, to: toView, gap: 10).constraints.first


		// then
		assertThat(constraint?.constant, presentAnd(equalTo(10)))
		assertThat(constraint?.firstAttribute, equalTo(.top))

		assertThat(constraint?.firstItem, presentAnd(instanceOf(UIView.self, and: equalTo(view))))
		assertThat(constraint?.secondAttribute, presentAnd(equalTo(.bottom)))
		assertThat(constraint?.secondItem, presentAnd(instanceOf(UIView.self, and: equalTo(toView))))
	}


	@Test func is_pinned_to_view_with_gap_default() {
		let superView = UIView()
		superView.addSubview(view)
		superView.addSubview(toView)

		// when
		let constraint = view.layout.pin(.top, to: toView, gap: .margin).constraints.first


		// then
		assertThat(constraint?.constant, presentAnd(equalTo(8)))
	}

	@Test func is_pinned_multiple_to_view_with_gap_default() {
		let superView = UIView()
		superView.addSubview(view)

		// when
		let constraints = view.layout.pin(.top, .bottom, .leading, gap: .margin).constraints


		// then
		for constraint in constraints {
			assertThat(constraint.constant, presentAnd(equalTo(8)))
		}
	}

	@Test func set_width_and_height_equal() throws {
		toView.addSubview(view)

		// when
		view.layout.equalWidthAndHeight()

		// then
		assertThat(view.constraints, hasCount(1))

		guard let constraint = view.constraints.first else {
			Issue.record("constraint not present")
			return
		}

		assertThat(constraint.constant, equalTo(0))
		assertThat(constraint.firstAttribute, equalTo(.width))
		assertThat(constraint.secondAttribute, equalTo(.height))


		assertThat(constraint.firstItem, presentAnd(instanceOf(UIView.self, and: equalTo(view))))
		assertThat(constraint.secondItem, presentAnd(instanceOf(UIView.self, and: equalTo(view))))

		assertThat(constraint.relation, equalTo(.equal))
	}


	@Test func first_view_is_on_top_of_second() {
		let superView = UIView()

		superView.addSubview(view)
		superView.addSubview(toView)

		// when
		view.layout.stack(onTopOf: toView)

		// then
		let constraint = constraintAtIndex(0, ofView: superView)
		assertThat(constraint.constant, equalTo(0.0))
		assertThat(constraint.firstAttribute, equalTo(.bottom))
		assertThat(constraint.secondAttribute, equalTo(.top))

		assertThatFirstItemOf(constraint, equalToView: view)
		assertThatSecondItemOf(constraint, equalToView: toView)

		assertThat(constraint.relation, equalTo(.equal))

	}


	@Test func first_view_is_on_top_of_second_with_gap() {
		let superView = UIView()

		superView.addSubview(view)
		superView.addSubview(toView)

		// when
		view.layout.stack(onTopOf: toView, gap: 11)

		// then
		let constraint = constraintAtIndex(0, ofView: superView)
		assertThat(constraint.constant, equalTo(-11.0))
	}

	@Test func equalWidth_with_constant() throws {
		let secondView = UIView()
		toView.addSubview(view)
		toView.addSubview(secondView)

		// when
		view.layout.equalWidth(with: secondView, constant: 100)

		// then
		assertThat(toView.constraints, hasCount(1))
		let constraint = try #require(toView.constraints.first)
		assertThat(constraint.constant, equalTo(100))
	}

	@Test func equalHeigth_with_constant() throws {
		let secondView = UIView()
		toView.addSubview(view)
		toView.addSubview(secondView)

		// when
		view.layout.equalHeight(with: secondView, constant: 99)

		// then
		assertThat(toView.constraints, hasCount(1))
		let constraint = try #require(toView.constraints.first)
		assertThat(constraint.constant, equalTo(99))

	}

	@Test func can_record() throws {

		let superView = UIView()
		superView.addSubview(view)
		let layout = view.layout
		layout.pin(.top)

		// when
		layout.startRecording()
		layout.pin(.bottom)


		// then
		let constraints = layout.finishRecording()
		assertThat(constraints, hasCount(1))
	}

	@Test func can_record_using_recorder() throws {
		let superView = UIView()
		superView.addSubview(view)
		let recorder = LayoutConstraintsRecorder()
		let layout = view.layout
		layout.pin(.top)

		// when
		view.layout
			.pin(.top)
			.startRecording(recorder: recorder)
			.pin(.bottom)
			.stopRecording()
			.pin(.leading)

		// then
		assertThat(recorder.constraints, hasCount(1))
	}
}
