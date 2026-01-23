# frozen_string_literal: true

require "support/base_element_test"

class SectionHeaderTest < BaseElementTest
  def setup
    super
    load_test_file("SectionHeaders")
  end

  def test_section_header
    assert_equal "Section Heading", element_type_at(0), error_for_index(0)
  end

  def test_no_space_between_hash_and_header
    assert_equal "Section Heading", element_type_at(1), error_for_index(1)
  end

  def test_all_caps_no_space
    assert_equal "Section Heading", element_type_at(2), error_for_index(2)
  end

  def test_all_caps
    assert_equal "Section Heading", element_type_at(3), error_for_index(3)
  end

  def test_number_only
    assert_equal "Section Heading", element_type_at(4), error_for_index(4)
  end

  def test_section_depth
    assert_equal "Section Heading", element_type_at(5), error_for_index(5)
    assert_equal 2, elements.fetch(5).section_depth, error_for_index(5)

    assert_equal "Section Heading", element_type_at(6), error_for_index(6)
    assert_equal 3, elements.fetch(6).section_depth, error_for_index(6)
  end
end
