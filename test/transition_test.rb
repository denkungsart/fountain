# frozen_string_literal: true

require "support/base_element_test"

class TransitionTest < BaseElementTest
  def setup
    super
    load_test_file("Transitions")
  end

  def test_cut_to
    assert_equal "Transition", element_type_at(0), error_for_index(0)
  end

  def test_smash_cut_to
    assert_equal "Transition", element_type_at(1), error_for_index(1)
  end

  def test_fade_to_black
    assert_equal "Transition", element_type_at(2), error_for_index(2)
  end

  def test_forced_transition
    assert_equal "Transition", element_type_at(3), error_for_index(3)
  end

  def test_not_transition_with_trailing_spaces
    refute_equal "Transition", element_type_at(4), error_for_index(4)
  end

  def test_custom_transition_ending_with_to
    assert_equal "Transition", element_type_at(5), error_for_index(5)
  end

  def test_minimum_transition
    assert_equal "Transition", element_type_at(6), error_for_index(6)
  end
end
