# frozen_string_literal: true

require "test_helper"

class BrickAndSteelTest < Minitest::Test
  def setup
    super
    path = fixture_path("Brick And Steel", ext: "txt")
    @script = Fountain::Script.new(file: path)
  end

  def test_script_loading
    refute_nil @script
  end

  def test_scene_headings
    [0, 23, 32, 40, 49, 55].each do |index|
      element = @script.elements.fetch(index)
      assert_equal "Scene Heading", element.element_type, "Index #{index}: [#{element.element_type}] #{element.element_text}"
    end
  end

  def test_characters
    [3, 5, 18, 20, 25].each do |index|
      element = @script.elements.fetch(index)
      assert_equal "Character", element.element_type, "Index #{index}: [#{element.element_type}] #{element.element_text}"
    end
  end

  def test_dialogues
    [4, 12, 27].each do |index|
      element = @script.elements.fetch(index)
      assert_equal "Dialogue", element.element_type, "Index #{index}: [#{element.element_type}] #{element.element_text}"
    end
  end

  def test_parentheticals
    [11, 26].each do |index|
      element = @script.elements.fetch(index)
      assert_equal "Parenthetical", element.element_type, "Index #{index}: [#{element.element_type}] #{element.element_text}"
    end
  end

  def test_transitions
    [22, 31, 68, 77].each do |index|
      element = @script.elements.fetch(index)
      assert_equal "Transition", element.element_type, "Index #{index}: [#{element.element_type}] #{element.element_text}"
    end
  end

  def test_actions
    [1, 16, 30, 52].each do |index|
      element = @script.elements.fetch(index)
      assert_equal "Action", element.element_type, "Index #{index}: [#{element.element_type}] #{element.element_text}"
    end
  end

  def test_centered_elements
    [50, 51].each do |index|
      element = @script.elements.fetch(index)
      assert element.is_centered, "Index #{index}: [#{element.element_type}] #{element.element_text}"
    end
  end

  def test_dual_dialogue
    [18, 20].each do |index|
      element = @script.elements.fetch(index)
      assert element.is_dual_dialogue, "Index #{index}: [#{element.element_type}] #{element.element_text}"
    end
  end

  def test_preserve_spaces
    expected = "\t*Did you know Brick and Steel are retired?*"
    element = @script.elements.fetch(27)
    assert_equal expected, element.element_text
  end

  def test_title_page
    assert_equal 6, @script.title_page.count
  end

  def test_title
    title = @script.title_page[0]["title"]
    assert_equal 2, title.count
  end
end
