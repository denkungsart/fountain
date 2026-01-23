# frozen_string_literal: true

require "test_helper"

class BaseElementTest < Minitest::Test
  attr_reader :elements

  private

  def load_test_file(filename, ext: "fountain")
    path = fixture_path(filename, ext: ext)
    parser = Fountain::FastParser.new(File.read(path))
    @elements = parser.elements
  end

  def element_type_at(index)
    elements.fetch(index).element_type
  end

  def element_text_at(index)
    elements.fetch(index).element_text
  end

  def error_for_index(index)
    elements.fetch(index).description
  end
end
