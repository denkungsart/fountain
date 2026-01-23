# frozen_string_literal: true

require "support/base_element_test"

class BoneyardTest < BaseElementTest
  def setup
    super
    load_test_file("Boneyard")
  end

  def test_single_line_boneyard
    assert_equal "Boneyard", element_type_at(1), error_for_index(1)
  end

  def test_multi_line_boneyard
    assert_equal "Boneyard", element_type_at(2), error_for_index(2)
  end
end
