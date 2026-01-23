# frozen_string_literal: true

require "support/base_element_test"

class IndentingTest < BaseElementTest
  def setup
    super
    load_test_file("Indenting")
  end

  def test_transition
    assert_equal "Transition", element_type_at(0), error_for_index(0)
  end

  def test_character_cue
    assert_equal "Character", element_type_at(3), error_for_index(3)
  end

  def test_dialogue
    assert_equal "Dialogue", element_type_at(4), error_for_index(4)
  end

  def test_parenthetical
    assert_equal "Parenthetical", element_type_at(6), error_for_index(6)
  end
end
