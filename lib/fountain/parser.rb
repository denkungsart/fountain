# frozen_string_literal: true

require "fountain/regexes"
require "fountain/element"

module Fountain
  class Parser
    class << self
      def parse_body(string)
        script_content = body_of_string(string)

        block_comment_regex = Regexp.new(Regexes::BLOCK_COMMENT_PATTERN)
        bracket_comment_regex = Regexp.new(Regexes::BRACKET_COMMENT_PATTERN)

        script_content.scan(block_comment_regex).flatten.each do |block_comment|
          modified_block = block_comment.gsub("\n", Regexes::NEWLINE_REPLACEMENT)
          script_content = script_content.gsub(block_comment, modified_block)
        end

        script_content.scan(bracket_comment_regex).flatten.each do |bracket_comment|
          modified_block = bracket_comment.gsub("\n", Regexes::NEWLINE_REPLACEMENT)
          script_content = script_content.gsub(bracket_comment, modified_block)
        end

        script_content = script_content.gsub("<", "&lt;")
        script_content = script_content.gsub(">", "&gt;")
        script_content = script_content.gsub("...", "::trip::")

        patterns = Regexes::PATTERNS
        templates = Regexes::TEMPLATES
        raise ArgumentError, "Pattern/template count mismatch" unless patterns.length == templates.length

        patterns.each_with_index do |pattern, index|
          script_content = script_content.gsub(Regexp.new(pattern), templates[index])
        end

        tag_matching = Regexp.new("<([a-zA-Z\\s]+)>([^<>]*)<\\/[a-zA-Z\\s]+>")
        element_texts = script_content.scan(tag_matching).map { |match| match[1] }
        element_types = script_content.scan(tag_matching).map { |match| match[0] }

        raise ArgumentError, "Text and type counts don't match" unless element_texts.length == element_types.length

        elements_array = []

        element_texts.each_with_index do |text, index|
          element_type = element_types[index]
          element = Element.new

          cleaned_text = text.dup
          cleaned_text = cleaned_text.gsub("&lt;", "<")
          cleaned_text = cleaned_text.gsub("&gt;", ">")
          cleaned_text = cleaned_text.gsub("::trip::", "...")

          if element_type == "Scene Heading"
            scene_number_regex = Regexp.new(Regexes::SCENE_NUMBER_PATTERN, Regexp::IGNORECASE)
            match = cleaned_text.match(scene_number_regex)
            if match
              element.scene_number = match[2]
              cleaned_text = cleaned_text.gsub(match[1], "")
            end
          end

          element.element_type = element_type
          element.element_text = cleaned_text.gsub(/\n+\z/, "").gsub(/\A\n+/, "")

          if element.element_text.match?(Regexp.new(Regexes::CENTERED_TEXT_PATTERN))
            element.is_centered = true
            center_match = element.element_text.match(/(>?)\s*([^<>\n]*)\s*(<?)/)
            element.element_text = center_match[2].strip if center_match
          end

          if element.element_type == "Scene Heading"
            element.element_text = element.element_text.match(/^\.?(.+)/)[1]
          end

          if element.element_type == "Section Heading"
            section_match = element.element_text.match(Regexp.new(Regexes::SECTION_HEADER_PATTERN))
            if section_match
              depth_chars = section_match[2]
              element.section_depth = depth_chars.length
              element.element_text = section_match[3]
            end
          end

          if index > 1 && element.element_type == "Character" && element.element_text.match?(Regexp.new(Regexes::DUAL_DIALOGUE_PATTERN))
            element.is_dual_dialogue = true
            element.element_text = element.element_text.gsub(/\s*\^$/, "")

            j = index - 1
            dialogue_block_types = ["Dialogue", "Parenthetical"]
            while j >= 0
              previous_element = elements_array[j]
              if previous_element.element_type == "Character"
                previous_element.is_dual_dialogue = true
                previous_element.element_text = previous_element.element_text.gsub("^", "")
              end
              j -= 1
              break unless j >= 0 && dialogue_block_types.include?(previous_element.element_type)
            end
          end

          elements_array << element
        end

        elements_array
      end

      def parse_body_file(path)
        parse_body(File.read(path, encoding: "UTF-8"))
      end

      def parse_title_page(string)
        raw_title_page = title_page_of_string(string)
        contents = []

        split_title_page = raw_title_page.split("\n")

        open_directive = nil
        directive_data = []

        split_title_page.each do |line|
          if line.match?(Regexp.new(Regexes::INLINE_DIRECTIVE_PATTERN))
            if open_directive && directive_data.any?
              contents << { open_directive => directive_data }
              directive_data = []
            end
            open_directive = nil

            match = line.match(Regexp.new(Regexes::INLINE_DIRECTIVE_PATTERN))
            key = match[1].downcase
            val = match[2]

            key = "authors" if key == "author" || key == "author(s)"
            contents << { key => [val] }
          elsif line.match?(Regexp.new(Regexes::MULTI_LINE_DIRECTIVE_PATTERN))
            if open_directive && directive_data.any?
              contents << { open_directive => directive_data }
            end

            match = line.match(Regexp.new(Regexes::MULTI_LINE_DIRECTIVE_PATTERN))
            open_directive = match[1].downcase
            directive_data = []

            open_directive = "authors" if open_directive == "author" || open_directive == "author(s)"
          else
            data_match = line.match(Regexp.new(Regexes::MULTI_LINE_DATA_PATTERN))
            directive_data << data_match[2] if data_match
          end
        end

        contents << { open_directive => directive_data } if open_directive && directive_data.any?
        contents
      end

      def parse_title_page_file(path)
        parse_title_page(File.read(path, encoding: "UTF-8"))
      end

      private

      def body_of_string(string)
        body = string.dup
        body = body.gsub(/^\n+/, "")

        first_blank_index = body.index("\n\n")
        if first_blank_index
          before_blank_range = body[0..first_blank_index]
          document_top = before_blank_range + "\n"

          if document_top.match?(Regexp.new(Regexes::TITLE_PAGE_PATTERN))
            body = body.sub(before_blank_range, "")
          end
        end

        "\n\n#{body}\n\n"
      end

      def title_page_of_string(string)
        body = string.dup
        body = body.gsub(/^\n+/, "")

        first_blank_index = body.index("\n\n")
        if first_blank_index
          before_blank_range = body[0..first_blank_index]
          document_top = before_blank_range + "\n"

          if document_top.match?(Regexp.new(Regexes::TITLE_PAGE_PATTERN))
            document_top = document_top.gsub(/^\n+/, "").gsub(/\n+$/, "")
            return document_top
          end
        end

        ""
      end
    end
  end
end
