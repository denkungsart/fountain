# frozen_string_literal: true

require "test_helper"

class ScriptTest < Minitest::Test
  def setup
    super
    @script = Fountain::Script.new
  end

  def test_has_version_number
    refute_nil Fountain::VERSION
  end

  def test_init_from_string
    script = Fountain::Script.new(string: "FADE IN:")
    refute_nil script
  end

  def test_load_file
    path = fixture_path("Big Fish")
    @script.load_file(path)
    refute_nil @script
  end

  def test_load_string
    @script.load_string("FADE IN:")
    refute_nil @script
  end

  def test_string_from_title_page
    expected = "Title: A Simple Script\nAuthor: Nima Yousefi\nDraft date: 2/1/2012\n"
    path = fixture_path("Simple")
    @script.load_file(path)
    assert_equal expected, @script.string_from_title_page
  end

  def test_element_description
    input = "FADE IN:\n\nINT. HOUSE - DAY\n\nMAN\nI'm in the house.\n\n> The end. <"
    @script.load_string(input)
    elements = @script.elements

    assert_equal "Action: FADE IN:", elements[0].description
    assert_equal "Scene Heading: INT. HOUSE - DAY", elements[1].description
    assert_equal "Character: MAN", elements[2].description
    assert_equal "Dialogue: I'm in the house.", elements[3].description
    assert_equal "Action (centered): The end.", elements[4].description
  end

  def test_script_description
    input = "FADE IN:\n\nINT. HOUSE - DAY\n\nMAN\nI'm in the house.\n\n> The end. <"
    @script.load_string(input)
    assert_equal input, @script.description
  end

  def test_titles_without_colons
    input = "Title:\n\tI KNOW WHAT YOU DID\n\tLAST SUMMER"
    @script.load_string(input)
    assert_equal input, @script.description
  end

  def test_titles_with_colons
    input = "Title:\n\tI KNOW WHAT YOU DID:\n\tLAST SUMMER"
    @script.load_string(input)
    assert_equal input, @script.description
  end
end
