; extends
; itzt, Lua.
;
; The standard query already paints `function`, `if`, `for`, `while` by
; capture name. Here we add the two things Lua cannot express through a
; capture alone: declared names, and the closer of each block.

; --- declared names ---------------------------------------------------------

(variable_declaration
  (assignment_statement
    (variable_list (identifier) @declname))
  (#set! priority 105))

; --- callable definitions ---------------------------------------------------

(function_declaration name: (identifier) @function.definition
  (#set! priority 105))

(function_declaration name: (dot_index_expression field: (identifier) @function.definition)
  (#set! priority 105))

(function_declaration name: (method_index_expression method: (identifier) @function.definition)
  (#set! priority 105))

(variable_declaration
  (assignment_statement
    (variable_list (identifier) @function.definition)
    (expression_list (function_definition)))
  (#set! priority 105))

; --- block closers ----------------------------------------------------------

(function_declaration "end" @block.callable
  (#set! priority 105))

(function_definition "end" @block.callable
  (#set! priority 105))

(if_statement "end" @block.conditional
  (#set! priority 105))

(for_statement "end" @block.loop
  (#set! priority 105))

(while_statement "end" @block.loop
  (#set! priority 105))

(repeat_statement "until" @block.loop
  (#set! priority 105))
