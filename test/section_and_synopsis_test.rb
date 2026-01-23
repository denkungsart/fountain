# frozen_string_literal: true

require "test_helper"

class SectionAndSynopsisTest < Minitest::Test
  def setup
    super
    path = fixture_path("Sections-Complex")
    @script = Fountain::Script.new(file: path)
  end

  def test_section_header
    assert_equal "Section Heading", element_type_at(3), error_for_element_at_index(3)
    assert_equal 1, section_depth_at(3), error_for_element_at_index(3)
  end

  def test_section_header_without_preceding_newline
    assert_equal "Section Heading", element_type_at(4), error_for_element_at_index(4)
    assert_equal 2, section_depth_at(4), error_for_element_at_index(4)
  end

  def test_synopsis_without_preceding_newline
    assert_equal "Synopsis", element_type_at(1), error_for_element_at_index(1)
  end

  private

  def error_for_element_at_index(index)
    @script.elements.fetch(index).description
  end

  def element_type_at(index)
    @script.elements.fetch(index).element_type
  end

  def section_depth_at(index)
    element = @script.elements.fetch(index)
    flunk("Element at index #{index} is not a section header") unless element.element_type == "Section Heading"
    element.section_depth
  end
end
