# frozen_string_literal: true

require "fountain/element"

module Fountain
  class FastParser
    INLINE_DIRECTIVE_PATTERN = /^([^\t\s][^:]+):\s*([^\t\s].*$)/
    DIRECTIVE_PATTERN = /^([^\t\s][^:]+):([\t\s]*$)/

    attr_reader :elements, :title_page

    def initialize(contents)
      @elements = []
      @title_page = []
      parse_contents(contents.to_s)
    end

    def self.from_file(path)
      new(File.read(path, encoding: "UTF-8"))
    end

    private

    def parse_contents(contents)
      contents = contents.sub(/\A\s*/, "")
      contents = contents.gsub(/\r\n|\r|\n/, "\n")
      contents = "#{contents}\n\n"

      first_blank_index = contents.index("\n\n")
      top_of_document = first_blank_index ? contents[0...first_blank_index] : contents

      found_title_page = false
      open_key = ""
      open_values = []
      top_lines = top_of_document.split("\n", -1)

      top_lines.each do |line|
        if line == "" || line.match?(DIRECTIVE_PATTERN)
          found_title_page = true

          unless open_key.empty?
            @title_page << { open_key => open_values }
          end

          match = line.match(DIRECTIVE_PATTERN)
          open_key = match ? match[1].downcase : ""
          open_key = "authors" if open_key == "author"
          open_values = []
        elsif line.match?(INLINE_DIRECTIVE_PATTERN)
          found_title_page = true

          unless open_key.empty?
            @title_page << { open_key => open_values }
            open_key = ""
            open_values = []
          end

          match = line.match(INLINE_DIRECTIVE_PATTERN)
          key = match[1].downcase
          value = match[2]
          key = "authors" if key == "author"

          @title_page << { key => [value] }
          open_key = ""
          open_values = []
        elsif found_title_page
          open_values << line.strip
        end
      end

      if found_title_page
        if !(open_key != "" && open_values.empty? && @title_page.empty?)
          unless open_key.empty?
            @title_page << { open_key => open_values }
            open_key = ""
            open_values = []
          end
          contents = contents.sub(top_of_document, "")
        end
      end

      contents = "\n#{contents}"
      lines = contents.split(/\n/, -1)

      newlines_before = 0
      index = -1
      is_comment_block = false
      is_inside_dialogue_block = false
      comment_text = +""

      lines.each do |line|
        index += 1

        if !line.empty? && line.start_with?("~")
          last_element = elements.last

          if last_element.nil?
            elements << Element.of("Lyrics", line)
            newlines_before = 0
            next
          end

          if last_element.element_type == "Lyrics" && newlines_before.positive?
            elements << Element.of("Lyrics", " ")
          end

          elements << Element.of("Lyrics", line)
          newlines_before = 0
          next
        end

        if !line.empty? && line.start_with?("!")
          elements << Element.of("Action", line)
          newlines_before = 0
          next
        end

        if !line.empty? && line.start_with?("@")
          elements << Element.of("Character", line)
          newlines_before = 0
          is_inside_dialogue_block = true
          next
        end

        if line.match?(/^\s{2}$/) && is_inside_dialogue_block
          newlines_before = 0
          last_element = elements.last

          if last_element&.element_type == "Dialogue"
            last_element.element_text = "#{last_element.element_text}\n#{line}"
          else
            elements << Element.of("Dialogue", line)
          end
          next
        end

        if line.match?(/^\s{2,}$/)
          elements << Element.of("Action", line)
          newlines_before = 0
          next
        end

        if line == "" && !is_comment_block
          is_inside_dialogue_block = false
          newlines_before += 1
          next
        end

        if line.match?(/^\/\*/)
          if line.match?(/\*\/\s*$/)
            text = line.gsub("/*", "").gsub("*/", "")
            is_comment_block = false
            elements << Element.of("Boneyard", text)
            newlines_before = 0
          else
            is_comment_block = true
            comment_text << "\n"
          end
          next
        end

        if line.match?(/\*\/\s*$/)
          text = line.gsub("*/", "")
          if text.nil? || text.match?(/^\s*$/)
            comment_text << text.to_s.strip
          end
          is_comment_block = false
          elements << Element.of("Boneyard", comment_text)
          comment_text = +""
          newlines_before = 0
          next
        end

        if is_comment_block
          comment_text << line
          comment_text << "\n"
          next
        end

        if line.match?(/^={3,}\s*$/)
          elements << Element.of("Page Break", line)
          newlines_before = 0
          next
        end

        trimmed = line.strip
        if !trimmed.empty? && trimmed.start_with?("=")
          text = line.sub(/^\s*={1}/, "")
          elements << Element.of("Synopsis", text)
          next
        end

        if newlines_before.positive? && line.match?(/^\s*\[{2}\s*([^\]\n])+\s*\]{2}\s*$/)
          text = line.gsub("[[", "").gsub("]]", "").strip
          elements << Element.of("Comment", text)
          next
        end

        if !trimmed.empty? && trimmed.start_with?("#")
          newlines_before = 0
          markup_match = line.match(/^\s*#+/)
          depth = markup_match[0].length
          text = line[(markup_match.end(0))..-1]
          next if text.nil? || text == ""

          element = Element.of("Section Heading", text)
          element.section_depth = depth
          elements << element
          next
        end

        if line.length > 1 && line.start_with?(".") && !line.start_with?("..")
          newlines_before = 0
          scene_number = nil
          text = nil

          if line.match?(/#([^\n#]*?)#\s*$/)
            scene_number = line.match(/#([^\n#]*?)#\s*$/)[1]
            text = line.gsub(/#([^\n#]*?)#\s*$/, "")
            text = text[1..-1].strip
          else
            text = line[1..-1].strip
          end

          element = Element.of("Scene Heading", text)
          element.scene_number = scene_number if scene_number
          elements << element
          next
        end

        if newlines_before.positive? && line.match?(/^(INT|EXT|EST|(I|INT)\.?\/(E|EXT)\.?)[\.\-\s][^\n]+$/i)
          newlines_before = 0
          scene_number = nil
          text = nil

          if line.match?(/#([^\n#]*?)#\s*$/)
            scene_number = line.match(/#([^\n#]*?)#\s*$/)[1]
            text = line.gsub(/#([^\n#]*?)#\s*$/, "")
          else
            text = line
          end

          element = Element.of("Scene Heading", text)
          element.scene_number = scene_number if scene_number
          elements << element
          next
        end

        if line.match?(/[^a-z]*TO:$/)
          newlines_before = 0
          elements << Element.of("Transition", line)
          next
        end

        line_with_trimmed_leading = line.sub(/^\s*/, "")
        transitions = ["FADE OUT.", "CUT TO BLACK.", "FADE TO BLACK."]
        if transitions.include?(line_with_trimmed_leading)
          newlines_before = 0
          elements << Element.of("Transition", line)
          next
        end

        if !line.empty? && line.start_with?(">")
          if line.length > 1 && line.end_with?("<")
            text = line[1..-1].strip
            text = text[0...-1].strip

            element = Element.of("Action", text)
            element.is_centered = true
            elements << element
            newlines_before = 0
            next
          else
            text = line[1..-1].strip
            elements << Element.of("Transition", text)
            newlines_before = 0
            next
          end
        end

        if newlines_before.positive? && line.match?(/^[^a-z]+(\(cont'd\))?$/)
          next_index = index + 1
          if next_index < lines.length
            next_line = lines[next_index]
            unless next_line == ""
              newlines_before = 0
              element = Element.of("Character", line)

              if line.match?(/\^\s*$/)
                element.is_dual_dialogue = true
                element.element_text = element.element_text.gsub(/\s*\^\s*$/, "")

                found_previous_character = false
                idx = elements.length - 1
                while idx >= 0 && !found_previous_character
                  previous_element = elements[idx]
                  if previous_element.element_type == "Character"
                    previous_element.is_dual_dialogue = true
                    found_previous_character = true
                  end
                  idx -= 1
                end
              end

              elements << element
              is_inside_dialogue_block = true
              next
            end
          end
        end

        if is_inside_dialogue_block
          if newlines_before.zero? && line.match?(/^\s*\(/)
            elements << Element.of("Parenthetical", line)
            next
          end

          last_element = elements.last
          if last_element&.element_type == "Dialogue"
            last_element.element_text = "#{last_element.element_text}\n#{line}"
          else
            elements << Element.of("Dialogue", line)
          end
          next
        end

        if newlines_before.zero? && elements.any?
          previous_element = elements.last
          previous_element.element_type = "Action" if previous_element.element_type == "Scene Heading"
          previous_element.element_text = "#{previous_element.element_text}\n#{line}"
          elements[-1] = previous_element
          newlines_before = 0
          next
        end

        elements << Element.of("Action", line)
        newlines_before = 0
      end
    end
  end
end
