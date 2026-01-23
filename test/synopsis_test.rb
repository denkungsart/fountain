# frozen_string_literal: true

require "support/base_element_test"

class SynopsisTest < BaseElementTest
  def setup
    super
    load_test_file("Synopses")
  end

  def test_synopsis
    assert_equal "Synopsis", element_type_at(1), error_for_index(1)
  end

  def test_synopsis_without_space_between_mark_and_text
    assert_equal "Synopsis", element_type_at(3), error_for_index(3)
  end

  def test_all_caps_synopsis
    assert_equal "Synopsis", element_type_at(5), error_for_index(5)
  end
end
