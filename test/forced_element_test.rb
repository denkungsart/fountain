# frozen_string_literal: true

require "support/base_element_test"

class ForcedElementTest < BaseElementTest
  def setup
    super
    load_test_file("ForcedElements")
  end

  def test_forced_action
    assert_equal "Action", element_type_at(0), error_for_index(0)
  end

  def test_forced_character_cue
    assert_equal "Character", element_type_at(1), error_for_index(1)
  end

  def test_lyrics
    assert_equal "Lyrics", element_type_at(4), error_for_index(4)
  end
end
