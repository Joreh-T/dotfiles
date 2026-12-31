; rainbow-delimiters for the vim treesitter grammar (2026 rewrite)
;
; The grammar no longer places parentheses flat inside binary/ternary/unary
; nodes: there is now a proper `parenthesized_expression` node, so one generic
; pattern covers every parenthesized context. The old upstream query still
; targets the pre-rewrite grammar (`dictionnary`, `tuple_pattern`-style nodes)
; and errors out on parsers built from the new grammar.
;
; NOTE: unlike the old best-effort variants, nested parens now alternate
; colors correctly because they are real nested nodes.

(list
  "[" @delimiter
  "]" @delimiter) @container

(dictionary
  "{" @delimiter
  (dictionary_entry
    ":" @delimiter)?
  "}" @delimiter) @container

(call_expression
  "(" @delimiter
  ")" @delimiter) @container

(parenthesized_expression
  "(" @delimiter
  ")" @delimiter) @container
