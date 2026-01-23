# frozen_string_literal: true

require "support/base_element_test"

class SceneHeaderTest < BaseElementTest
  def setup
    super
    load_test_file("SceneHeaders")
  end

  def test_int
    assert_equal "Scene Heading", element_type_at(0), error_for_index(0)
  end

  def test_ext
    assert_equal "Scene Heading", element_type_at(1), error_for_index(1)
  end

  def test_space_separators
    assert_equal "Scene Heading", element_type_at(2), error_for_index(2)
    assert_equal "Scene Heading", element_type_at(3), error_for_index(3)
  end

  def test_int_ext
    assert_equal "Scene Heading", element_type_at(4), error_for_index(4)
  end

  def test_abbreviated_int_ext
    assert_equal "Scene Heading", element_type_at(6), error_for_index(6)
    assert_equal "Scene Heading", element_type_at(7), error_for_index(7)
    assert_equal "Scene Heading", element_type_at(8), error_for_index(8)
  end

  def test_est_header
    assert_equal "Scene Heading", element_type_at(11), error_for_index(11)
    assert_equal "Scene Heading", element_type_at(12), error_for_index(12)
  end

  def test_scene_header_with_date
    assert_equal "Scene Heading", element_type_at(13), error_for_index(13)
  end

  def test_forced_scene_header
    assert_equal "Scene Heading", element_type_at(14), error_for_index(14)
  end

  def test_not_a_forced_scene_header
    refute_equal "Scene Heading", element_type_at(15), error_for_index(15)
  end

  def test_requires_blank_lines_before_and_after
    refute_equal "Scene Heading", element_type_at(16), error_for_index(16)
  end

  def test_needs_separator_after_prefix
    refute_equal "Scene Heading", element_type_at(17), error_for_index(17)
  end

  def test_no_caps
    assert_equal "Scene Heading", element_type_at(18), error_for_index(18)
  end
end
