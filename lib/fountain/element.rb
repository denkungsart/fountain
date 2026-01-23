# frozen_string_literal: true

module Fountain
  class Element
    attr_accessor :element_type,
                  :element_text,
                  :is_centered,
                  :scene_number,
                  :is_dual_dialogue,
                  :section_depth

    def initialize(element_type: nil, element_text: nil)
      @element_type = element_type
      @element_text = element_text
      @is_centered = false
      @scene_number = nil
      @is_dual_dialogue = false
      @section_depth = 0
    end

    def self.of(element_type, element_text)
      new(element_type: element_type, element_text: element_text)
    end

    def description
      type_output = element_type.to_s.dup

      if is_centered
        type_output << " (centered)"
      elsif is_dual_dialogue
        type_output << " (dual dialogue)"
      elsif section_depth.to_i.positive?
        type_output << " (#{section_depth}d)"
      end

      "#{type_output}: #{element_text}"
    end
  end
end
