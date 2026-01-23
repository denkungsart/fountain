# frozen_string_literal: true

$LOAD_PATH.unshift File.expand_path("../lib", __dir__)
require "fountain"

require "minitest/autorun"

module FixtureHelper
  def fixture_path(name, ext: "fountain")
    File.expand_path("fixtures/#{name}.#{ext}", __dir__)
  end
end

class Minitest::Test
  include FixtureHelper
end
