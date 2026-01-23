# frozen_string_literal: true

require "fountain/fast_parser"
require "fountain/parser"
require "fountain/writer"

module Fountain
  class Script
    attr_accessor :filename, :elements, :title_page, :suppress_scene_numbers

    def initialize(file: nil, string: nil, parser: :fast)
      @suppress_scene_numbers = false
      @elements = []
      @title_page = []

      load_file(file, parser: parser) if file
      load_string(string, parser: parser) if string
    end

    def load_file(path, parser: :fast)
      @filename = File.basename(path)
      contents = File.read(path, encoding: "UTF-8")
      load_string(contents, parser: parser, set_filename: false)
    end

    def load_string(string, parser: :fast, set_filename: true)
      @filename = nil if set_filename
      case parser
      when :regex
        @elements = Parser.parse_body(string)
        @title_page = Parser.parse_title_page(string)
      else
        parsed = FastParser.new(string)
        @elements = parsed.elements
        @title_page = parsed.title_page
      end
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
