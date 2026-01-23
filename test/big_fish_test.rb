# frozen_string_literal: true

require "test_helper"

class BigFishTest < Minitest::Test
  def setup
    super
    path = fixture_path("Big Fish")
    @script = Fountain::Script.new(file: path)
  end

  def test_script_loading
    refute_nil @script
  end

  def test_scene_headings
    [11, 17, 31, 50].each do |index|
      element = @script.elements.fetch(index)
      assert_equal "Scene Heading", element.element_type, "Index #{index}: [#{element.element_type}] #{element.element_text}"
    end
  end

  def test_characters
    [6, 9, 13, 19, 39].each do |index|
      element = @script.elements.fetch(index)
      assert_equal "Character", element.element_type, "Index #{index}: [#{element.element_type}] #{element.element_text}"
    end
  end

  def test_dialogues
    [7, 10, 14, 16, 20, 24].each do |index|
      element = @script.elements.fetch(index)
      assert_equal "Dialogue", element.element_type, "Index #{index}: [#{element.element_type}] #{element.element_text}"
    end
  end

  def test_parentheticals
    [15, 23, 40, 70].each do |index|
      element = @script.elements.fetch(index)
      assert_equal "Parenthetical", element.element_type, "Index #{index}: [#{element.element_type}] #{element.element_text}"
    end
  end

  def test_transitions
    [209].each do |index|
      element = @script.elements.fetch(index)
      assert_equal "Transition", element.element_type, "Index #{index}: [#{element.element_type}] #{element.element_text}"
    end
  end

  def test_page_breaks
    [1].each do |index|
      element = @script.elements.fetch(index)
      assert_equal "Page Break", element.element_type, "Index #{index}: [#{element.element_type}] #{element.element_text}"
    end
  end

  def test_actions
    [0, 3, 38].each do |index|
      element = @script.elements.fetch(index)
      assert_equal "Action", element.element_type, "Index #{index}: [#{element.element_type}] #{element.element_text}"
    end
  end

  def test_title_page
    assert_equal 6, @script.title_page.count
  end

  def test_title
    title = @script.title_page[0]["title"]
    assert_equal 1, title.count
    assert_equal "Big Fish", title[0]
  end

  def test_credit
    credit = @script.title_page[1]["credit"]
    assert_equal 1, credit.count
    assert_equal "written by", credit[0]
  end

  def test_notes
    notes = @script.title_page[4]["notes"]
    assert_equal 3, notes.count
    assert_equal "FINAL PRODUCTION DRAFT", notes[0]
  end
end
