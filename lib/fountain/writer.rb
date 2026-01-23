# frozen_string_literal: true

require "fountain/regexes"

module Fountain
  class Writer
    class << self
      def document_from_script(script)
        document_content = body_from_script(script)
        title_page_content = title_page_from_script(script)

        document = +""
        document << "#{title_page_content}\n" unless title_page_content.empty?
        document << document_content.to_s unless document_content.to_s.empty?

        document.gsub(/\A\n+|\n+\z/, "")
      end

      def body_from_script(script)
        fountain_content = +""
        dual_dialogue_count = 0
        scene_heading_regex = Regexp.new(Regexes::SCENE_HEADER_PATTERN)
        transition_regex = Regexp.new(Regexes::TRANSITION_PATTERN)

        script.elements.each do |element|
          if (element.element_text.nil? || element.element_text.match?(/^[\s\n\t]*$/)) &&
             element.element_type != "Page Break"
            next
          end

          text_to_write = case element.element_type
                          when "Comment"
                            "\n[[#{element.element_text}]]"
                          when "Boneyard"
                            "/*#{element.element_text}*/"
                          when "Synopsis"
                            "=#{element.element_text}"
                          when "Scene Heading"
                            text = element.element_text.to_s
                            unless "\n#{element.element_text}\n".match?(scene_heading_regex)
                              text = ".#{text}"
                            end
                            if !script.suppress_scene_numbers && element.scene_number
                              text = "#{text} ##{element.scene_number}#"
                            end
                            text
                          when "Page Break"
                            "===="
                          when "Section Heading"
                            "#{"#" * element.section_depth}#{element.element_text}"
                          when "Transition"
                            if "\n#{element.element_text}\n".match?(transition_regex)
                              element.element_text.to_s
                            else
                              "> #{element.element_text}"
                            end
                          else
                            element.element_text.to_s
                          end

          if element.is_centered
            text_to_write = if text_to_write.match?(/[ ]$/)
                              "> #{text_to_write}<"
                            else
                              "> #{text_to_write} <"
                            end
          end

          if element.element_type == "Character" && element.is_dual_dialogue
            dual_dialogue_count += 1
            if dual_dialogue_count == 2
              text_to_write = "#{text_to_write} ^"
              dual_dialogue_count = 0
            end
          end

          if %w[Dialogue Parenthetical Comment].include?(element.element_type)
            fountain_content << "#{text_to_write}\n"
          else
            fountain_content << "\n#{text_to_write}\n"
          end
        end

        fountain_content
      end

      def title_page_from_script(script)
        title_page_content = +""
        return title_page_content unless script.title_page

        script.title_page.each do |dict|
          dict.each do |key, values|
            key_string = key.sub(/^./) { |match| match.upcase }
            if values.length == 1
              key_string = "Author" if key == "authors"
              title_page_content << "#{key_string}: #{values[0]}\n"
            else
              title_page_content << "#{key_string}:\n"
              values.each do |value|
                title_page_content << "\t#{value}\n"
              end
            end
          end
        end

        title_page_content
      end
    end
  end
end
