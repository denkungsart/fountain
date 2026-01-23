# frozen_string_literal: true

require "support/base_element_test"

class SceneNumberTest < BaseElementTest
  def setup
    super
    load_test_file("SceneNumbers")
  end

  def test_number
    assert_equal "Scene Heading", element_type_at(0), error_for_index(0)
    assert_equal "INT. HOUSE - DAY ", element_text_at(0), error_for_index(0)
    assert_equal "1", elements.fetch(0).scene_number, error_for_index(0)
  end

  def test_number_and_letter
    assert_equal "Scene Heading", element_type_at(1), error_for_index(1)
    assert_equal "INT. HOUSE - DAY ", element_text_at(1), error_for_index(1)
    assert_equal "1A", elements.fetch(1).scene_number, error_for_index(1)
  end

  def test_number_and_lowercase_letter
    assert_equal "Scene Heading", element_type_at(2), error_for_index(2)
    assert_equal "INT. HOUSE - DAY ", element_text_at(2), error_for_index(2)
    assert_equal "1a", elements.fetch(2).scene_number, error_for_index(2)
  end

  def test_letter_and_number
    assert_equal "Scene Heading", element_type_at(3), error_for_index(3)
    assert_equal "INT. HOUSE - DAY ", element_text_at(3), error_for_index(3)
    assert_equal "A1", elements.fetch(3).scene_number, error_for_index(3)
  end

  def test_dashes
    assert_equal "Scene Heading", element_type_at(4), error_for_index(4)
    assert_equal "INT. HOUSE - DAY ", element_text_at(4), error_for_index(4)
    assert_equal "I-1-A", elements.fetch(4).scene_number, error_for_index(4)
  end

  def test_number_with_period
    assert_equal "Scene Heading", element_type_at(5), error_for_index(5)
    assert_equal "INT. HOUSE - DAY ", element_text_at(5), error_for_index(5)
    assert_equal "1.", elements.fetch(5).scene_number, error_for_index(5)
  end

  def test_scene_header_with_extra_info
    assert_equal "Scene Heading", element_type_at(6), error_for_index(6)
    assert_equal "INT. HOUSE - DAY - FLASHBACK (1944) ", element_text_at(6), error_for_index(6)
    assert_equal "110A", elements.fetch(6).scene_number, error_for_index(6)
  end
end
