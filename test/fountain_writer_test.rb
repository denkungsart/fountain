# frozen_string_literal: true

require "test_helper"

class FountainWriterTest < Minitest::Test
  def setup
    super
    @script = Fountain::Script.new
  end

  def test_simple_read_write
    path = fixture_path("Simple")
    @script.load_file(path)

    input = File.read(path)
    output = @script.string_from_document
    assert_equal output, input, "\nElements: #{@script.elements.inspect}"
  end
end
