# frozen_string_literal: true

require "support/base_element_test"

class CenteredTest < BaseElementTest
  def setup
    super
    load_test_file("CenteredText")
  end

  def test_centered
    assert_equal "Action", element_type_at(0), error_for_index(0)
  end

  def test_not_centered
    assert_equal "Transition", element_type_at(1), error_for_index(1)
  end

  def test_no_spaces_between_brackets
    assert_equal "Action", element_type_at(2), error_for_index(2)
  end

  def test_lots_of_space_between_brackets
    assert_equal "Action", element_type_at(3), error_for_index(3)
  end
end
