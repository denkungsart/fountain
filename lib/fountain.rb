# frozen_string_literal: true

require_relative "fountain/version"
require_relative "fountain/regexes"
require_relative "fountain/element"
require_relative "fountain/parser"
require_relative "fountain/fast_parser"
require_relative "fountain/writer"
require_relative "fountain/script"

module Fountain
  class Error < StandardError; end
end
