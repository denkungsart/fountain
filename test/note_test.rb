# frozen_string_literal: true

require "support/base_element_test"

class NoteTest < BaseElementTest
  def setup
    super
    load_test_file("Notes")
  end

  def test_single_line_note
    assert_equal "Comment", element_type_at(1), error_for_index(1)
  end
end
