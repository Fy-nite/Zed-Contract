; ObjectIL highlights

; Keywords
[
  "module" "version" "class" "struct" "method" "constructor"
  "field" "local" "static" "public" "export" "require"
] @keyword

; Annotations
(annotation
  "@" @attribute)

(annotation
  name: (identifier) @attribute)

; Opcodes
(instruction
  opcode: (opcode) @function)

; Directives
(directive_name) @preproc

; Types
(builtin_type) @type.builtin

(named_type
  name: (identifier) @type)

(type_arguments
  "<" @punctuation.bracket
  ">" @punctuation.bracket)

(array_type
  "[" @punctuation.bracket
  "]" @punctuation.bracket)

; Declarations
(class_declaration
  name: (identifier) @type)

(struct_declaration
  name: (identifier) @type)

(module_declaration
  name: (identifier) @type)

(method_declaration
  name: (identifier) @function)

(field_declaration
  "field" .
  (identifier) @property)

(local_declaration
  "local" .
  (identifier) @variable)

(parameter
  (identifier) @variable.parameter
  .
  ":")

; Call targets - the identifier right before the argument list
(call_target
  (identifier) @function
  .
  (argument_list))

; Literals
(version_literal) @number
(int_literal) @number
(float_literal) @number

; Strings
(string) @string
(string_content) @string
(escape_sequence) @string.escape

; Comments
(line_comment) @comment

; Punctuation
["(" ")" "{" "}"] @punctuation.bracket
["," ":" "->"] @punctuation.delimiter
