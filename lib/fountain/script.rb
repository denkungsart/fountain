# frozen_string_literal: true

require "fountain/fast_parser"
require "fountain/writer"

module Fountain
  class Script
    attr_accessor :filename, :elements, :title_page, :suppress_scene_numbers

    def initialize(file: nil, string: nil)
      @suppress_scene_numbers = false
      @elements = []
      @title_page = []

      load_file(file) if file
      load_string(string) if string
    end

    def load_file(path)
      @filename = File.basename(path)
      contents = File.read(path, encoding: "UTF-8")
      load_string(contents, set_filename: false)
    end

    def load_string(string, set_filename: true)
      @filename = nil if set_filename
      parsed = FastParser.new(string)
      @elements = parsed.elements
      @title_page = parsed.title_page
    end

    def string_from_document
      Writer.document_from_script(self)
    end

    def string_from_title_page
      Writer.title_page_from_script(self)
    end

    def string_from_body
      Writer.body_from_script(self)
    end

    def write_to_file(path)
      document = Writer.document_from_script(self)
      File.write(path, document, mode: "w", encoding: "UTF-8")
      true
    rescue StandardError
      false
    end

    def description
      Writer.document_from_script(self)
    end
  end
end
