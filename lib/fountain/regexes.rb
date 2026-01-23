# frozen_string_literal: true

module Fountain
  module Regexes
    UNIVERSAL_LINE_BREAKS_PATTERN  = "\\r\\n|\\r|\\n"
    UNIVERSAL_LINE_BREAKS_TEMPLATE = "\n"

    SCENE_HEADER_PATTERN       = "(?<=\\n)(([iI][nN][tT]|[eE][xX][tT]|[^\\w][eE][sS][tT]|\\.|[iI]\\.?\\/[eE]\\.?)([^\\n]+))\\n"
    ACTION_PATTERN             = "([^<>]*?)(\\n{2}|\\n<)"
    MULTI_LINE_ACTION_PATTERN  = "\\n{2}(([^a-z\\n:]+?[\\.\\?,\\s!\\*_]*?)\\n{2}){1,2}"
    CHARACTER_CUE_PATTERN      = "(?<=\\n)([ \\t]*[^<>a-z\\s\\/\\n][^<>a-z:!\\?\\n]*[^<>a-z\\(!\\?:,\\n\\.][ \\t]?)\\n{1}(?!\\n)"
    DIALOGUE_PATTERN           = "(<(Character|Parenthetical)>[^<>\\n]+<\\/(Character|Parenthetical)>)([^<>]*?)(?=\\n{2}|\\n{1}<Parenthetical>)"
    PARENTHETICAL_PATTERN      = "(\\([^<>]*?\\)[\\s]?)\\n"
    TRANSITION_PATTERN         = "\\n([\\*_]*([^<>\\na-z]*TO:|FADE TO BLACK\\.|FADE OUT\\.|CUT TO BLACK\\.)[\\*_]*)\\n"
    FORCED_TRANSITION_PATTERN  = "\\n((&gt;|>)\\s*[^<>\\n]+)\\n"
    FALSE_TRANSITION_PATTERN   = "\\n((&gt;|>)\\s*[^<>\\n]+(&lt;\\s*))\\n"
    PAGE_BREAK_PATTERN         = "(?<=\\n)(\\s*[\\=\\-\\_]{3,8}\\s*)\\n{1}"
    CLEANUP_PATTERN            = "<Action>\\s*<\\/Action>"
    FIRST_LINE_ACTION_PATTERN  = "^\\n\\n([^<>\\n#]*?)\\n"
    SCENE_NUMBER_PATTERN       = "(\\#([0-9A-Za-z\\.\\)-]+)\\#)"
    SECTION_HEADER_PATTERN     = "((#+)(\\s*[^\\n]*))\\n?"

    SCENE_HEADER_TEMPLATE      = "\n<Scene Heading>\\1</Scene Heading>"
    ACTION_TEMPLATE            = "<Action>\\1</Action>\\2"
    MULTI_LINE_ACTION_TEMPLATE = "\n<Action>\\2</Action>"
    CHARACTER_CUE_TEMPLATE     = "<Character>\\1</Character>"
    DIALOGUE_TEMPLATE          = "\\1<Dialogue>\\4</Dialogue>"
    PARENTHETICAL_TEMPLATE     = "<Parenthetical>\\1</Parenthetical>"
    TRANSITION_TEMPLATE        = "\n<Transition>\\1</Transition>"
    FORCED_TRANSITION_TEMPLATE = "\n<Transition>\\1</Transition>"
    FALSE_TRANSITION_TEMPLATE  = "\n<Action>\\1</Action>"
    PAGE_BREAK_TEMPLATE        = "\n<Page Break></Page Break>\n"
    CLEANUP_TEMPLATE           = ""
    FIRST_LINE_ACTION_TEMPLATE = "<Action>\\1</Action>\n"
    SECTION_HEADER_TEMPLATE    = "<Section Heading>\\1</Section Heading>"

    BLOCK_COMMENT_PATTERN      = "\\n\\/\\*([^<>]+?)\\*\\/\\n"
    BRACKET_COMMENT_PATTERN    = "\\n\\[{2}([^<>]+?)\\]{2}\\n"
    SYNOPSIS_PATTERN           = "\\n={1}([^<>=][^<>]+?)\\n"

    BLOCK_COMMENT_TEMPLATE     = "\n<Boneyard>\\1</Boneyard>\n"
    BRACKET_COMMENT_TEMPLATE   = "\n<Comment>\\1</Comment>\n"
    SYNOPSIS_TEMPLATE          = "\n<Synopsis>\\1</Synopsis>\n"

    NEWLINE_REPLACEMENT        = "@@@@@"
    NEWLINE_RESTORE            = "\n"

    TITLE_PAGE_PATTERN             = "^([^\\n]+:(([ \\t]*|\\n)[^\\n]+\\n)+)+\\n"
    INLINE_DIRECTIVE_PATTERN       = "^([\\w\\s&]+):\\s*([^\\s][\\w&,\\.\\?!:\\(\\)\\/\\s-©\\*\\_]+)$"
    MULTI_LINE_DIRECTIVE_PATTERN   = "^([\\w\\s&]+):\\s*$"
    MULTI_LINE_DATA_PATTERN        = "^([ ]{2,8}|\\t)([^<>]+)$"

    DUAL_DIALOGUE_PATTERN          = "\\^\\s*$"
    CENTERED_TEXT_PATTERN          = "^>[^<>\\n]+<"

    PATTERNS = [
      UNIVERSAL_LINE_BREAKS_PATTERN,
      BLOCK_COMMENT_PATTERN,
      BRACKET_COMMENT_PATTERN,
      SYNOPSIS_PATTERN,
      PAGE_BREAK_PATTERN,
      FALSE_TRANSITION_PATTERN,
      FORCED_TRANSITION_PATTERN,
      SCENE_HEADER_PATTERN,
      FIRST_LINE_ACTION_PATTERN,
      TRANSITION_PATTERN,
      CHARACTER_CUE_PATTERN,
      PARENTHETICAL_PATTERN,
      DIALOGUE_PATTERN,
      SECTION_HEADER_PATTERN,
      ACTION_PATTERN,
      CLEANUP_PATTERN,
      NEWLINE_REPLACEMENT
    ].freeze

    TEMPLATES = [
      UNIVERSAL_LINE_BREAKS_TEMPLATE,
      BLOCK_COMMENT_TEMPLATE,
      BRACKET_COMMENT_TEMPLATE,
      SYNOPSIS_TEMPLATE,
      PAGE_BREAK_TEMPLATE,
      FALSE_TRANSITION_TEMPLATE,
      FORCED_TRANSITION_TEMPLATE,
      SCENE_HEADER_TEMPLATE,
      FIRST_LINE_ACTION_TEMPLATE,
      TRANSITION_TEMPLATE,
      CHARACTER_CUE_TEMPLATE,
      PARENTHETICAL_TEMPLATE,
      DIALOGUE_TEMPLATE,
      SECTION_HEADER_TEMPLATE,
      ACTION_TEMPLATE,
      CLEANUP_TEMPLATE,
      NEWLINE_RESTORE
    ].freeze
  end
end
