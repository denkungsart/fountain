# frozen_string_literal: true

require "support/base_element_test"

class DialogueTest < BaseElementTest
  def setup
    super
    load_test_file("Dialogue")
  end

  def test_character_cue
    assert_equal "Character", element_type_at(0), error_for_index(0)
  end

  def test_cue_with_parenthetical
    assert_equal "Character", element_type_at(2), error_for_index(2)
  end

  def test_cue_with_lowercase_contd
    assert_equal "Character", element_type_at(9), error_for_index(9)
  end

  def test_character_cue_with_numbers
    assert_equal "Character", element_type_at(20), error_for_index(20)
  end

  def test_cue_cannot_be_all_numerical
    assert_equal "Character", element_type_at(23), error_for_index(23)
  end

  def test_cue_can_be_indented
    assert_equal "Character", element_type_at(27), error_for_index(27)
  end

  def test_cue_with_caret
    assert_equal "Character", element_type_at(18), error_for_index(18)
  end

  def test_matching_dual_dialogue
    assert_equal "Character", element_type_at(16), error_for_index(16)
  end

  def test_removal_of_caret_markup
    assert_equal "EVE", element_text_at(18), error_for_index(18)
  end

  def test_parenthetical
    assert_equal "Parenthetical", element_type_at(5), error_for_index(5)
  end

  def test_parenthetical_at_end_of_block
    assert_equal "Parenthetical", element_type_at(15), error_for_index(15)
  end

  def test_parenthetical_can_be_indent
    assert_equal "Parenthetical", element_type_at(28), error_for_index(28)
  end

  def test_dialogue
    assert_equal "Dialogue", element_type_at(1), error_for_index(1)
  end

  def test_dialogue_with_line_breaks
    assert_equal "Dialogue", element_type_at(12), error_for_index(12)
  end

  def test_dialogue_all_caps
    assert_equal "Dialogue", element_type_at(8), error_for_index(8)
  end

  def test_dialogue_with_empty_line_in_the_middle
    assert_equal "Dialogue", element_type_at(26), error_for_index(26)
  end

  def test_dialogue_can_be_indented
    assert_equal "Dialogue", element_type_at(29), error_for_index(29)
  end
end
