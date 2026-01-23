# frozen_string_literal: true

require "support/base_element_test"

class MultilineActionTest < BaseElementTest
  def setup
    super
    load_test_file("MultilineAction")
  end

  def test_multiline_action
    assert_equal "Action", element_type_at(0), error_for_index(0)
    assert_equal "Action", element_type_at(1), error_for_index(1)
    assert_equal "Action", element_type_at(2), error_for_index(2)
  end
end
