; Contract language highlights

; Keywords
[
  "Contract" "fn" "if" "else" "while" "for" "switch" "case"
  "return" "var" "let" "fun" "new" "break" "continue"
  "static" "public" "private" "protected" "internal"
  "constructor" "struct" "enum" "namespace" "import"
  "throw" "try" "catch" "finally"
] @keyword

; Builtin types
(builtin_type) @type.builtin

; Literals
(boolean_literal) @boolean
(null_literal) @constant.builtin
(int_literal) @number
(float_literal) @number

; Strings
(string) @string
(string_content) @string
(escape_sequence) @string.escape
(interpolation
  "{" @punctuation.special
  "}" @punctuation.special)

; Comments
(line_comment) @comment

; Operators
[
  "=" "+=" "-=" "*=" "/=" "%="
  "==" "!=" "<" "<=" ">" ">="
  "+" "-" "*" "/" "%" "&&" "||" "!"
  "|>" ">>" ".." "->"
] @operator

; Punctuation
["(" ")" "[" "]" "{" "}"] @punctuation.bracket
["," "." ":" ";" "::"] @punctuation.delimiter

; Declarations
(contract_declaration
  name: (identifier) @type)

(struct_declaration
  name: (identifier) @type)

(enum_declaration
  name: (identifier) @type)

(enum_member
  name: (identifier) @constant)

(function_declaration
  name: (identifier) @function)

(field_declaration
  name: (identifier) @property)

(parameter
  name: (identifier) @variable.parameter)

(local_variable_declaration
  name: (identifier) @variable)

; Member access (generic fallback)
(member_expression
  property: (identifier) @property)

(scoped_expression
  name: (identifier) @property)

; Calls (after member fallback so functions win)
(call_expression
  function: (member_expression
    property: (identifier) @function))

(call_expression
  function: (identifier) @function)

; Type references
(named_type
  name: (identifier) @type)

(generic_expression
  name: (identifier) @type)

(type_arguments
  "<" @punctuation.bracket
  ">" @punctuation.bracket)

(array_type
  "[" @punctuation.bracket
  "]" @punctuation.bracket)

(function_type
  "->" @operator)

; Attributes
(attribute_list
  "<" @punctuation.bracket
  ">" @punctuation.bracket)

(attribute
  name: (identifier) @attribute)

; Misc
(this) @variable.special
