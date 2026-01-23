# Fountain

A small Ruby library for parsing and writing the Fountain screenplay format.

This gem is based on the original Objective-C implementation by Nima Yousefi
and John August. It provides a fast line-oriented parser, a regex-based parser,
and a writer that can round-trip Fountain documents.

## Installation

Add to your Gemfile:

```ruby
gem "fountain"
```

Then run:

```bash
bundle install
```

Or install directly:

```bash
gem install fountain
```

## Usage

### Parse a file

```ruby
require "fountain"

script = Fountain::Script.new(file: "path/to/script.fountain")

script.elements.each do |element|
  puts "#{element.element_type}: #{element.element_text}"
end
```

### Parse a string

```ruby
require "fountain"

input = "FADE IN:\n\nINT. HOUSE - DAY\n\nMAN\nHello."
script = Fountain::Script.new(string: input)

puts script.elements.map(&:description)
```

### Choose a parser

The default parser is the fast line-based parser. You can opt into the regex
parser for closer parity with the original regex implementation:

```ruby
script = Fountain::Script.new(string: input, parser: :regex)
```

You can also parse directly:

```ruby
elements = Fountain::Parser.parse_body(input)
contents = Fountain::Parser.parse_title_page(input)
```

### Title page

Title page data is returned as an array of hashes. Values are always arrays.

```ruby
script = Fountain::Script.new(file: "path/to/script.fountain")

script.title_page.each do |entry|
  entry.each do |key, values|
    puts "#{key}: #{values.join(", ")}" # key is lowercase
  end
end
```

### Element details

Each element has fields for type-specific metadata:

```ruby
element = script.elements.first

puts element.element_type
puts element.element_text
puts element.is_centered
puts element.is_dual_dialogue
puts element.scene_number
puts element.section_depth
```

### Writing Fountain

The writer reconstructs a document from a script:

```ruby
output = script.string_from_document
puts output
```

You can also render only the title page or body:

```ruby
script.string_from_title_page
script.string_from_body
```

### Suppress scene numbers

When writing, you can suppress scene numbers:

```ruby
script.suppress_scene_numbers = true
puts script.string_from_document
```

## API Reference

### Fountain::Script

- `Fountain::Script.new(file:, string:, parser:)`
- `load_file(path, parser: :fast)`
- `load_string(contents, parser: :fast)`
- `elements` (array of `Fountain::Element`)
- `title_page` (array of hashes)
- `string_from_document`, `string_from_title_page`, `string_from_body`
- `suppress_scene_numbers` (boolean)

### Fountain::Element

- `element_type` (String)
- `element_text` (String)
- `is_centered` (boolean)
- `is_dual_dialogue` (boolean)
- `scene_number` (String or nil)
- `section_depth` (Integer)
- `description` (String)

### Fountain::Parser

Regex-based parser:

- `parse_body(string)`
- `parse_title_page(string)`

### Fountain::FastParser

Fast line-based parser:

- `Fountain::FastParser.new(string)`
- `Fountain::FastParser.from_file(path)`
- `elements`
- `title_page`

## Testing

Run the test suite with:

```bash
bundle exec rake test
```

## License

This gem is available as open source under the terms of the MIT License.
