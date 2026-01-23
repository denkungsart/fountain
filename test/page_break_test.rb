# frozen_string_literal: true

require "support/base_element_test"

class PageBreakTest < BaseElementTest
  def setup
    super
    load_test_file("PageBreaks")
  end

  def test_page_break
    assert_equal "Page Break", element_type_at(1), error_for_index(1)
  end

  def test_long_page_break_mark
    assert_equal "Page Break", element_type_at(3), error_for_index(3)
  end
end
