; extends
; itzt, JavaScript. Same rules as TypeScript, minus the type-only nodes.

; --- declared names ---------------------------------------------------------

(variable_declarator name: (identifier) @declname
  (#set! priority 105))

(variable_declarator name: (object_pattern (shorthand_property_identifier_pattern) @declname)
  (#set! priority 105))

(variable_declarator name: (object_pattern (pair_pattern value: (identifier) @declname))
  (#set! priority 105))

(variable_declarator name: (array_pattern (identifier) @declname)
  (#set! priority 105))

; --- callable definitions ---------------------------------------------------

(function_declaration name: (identifier) @function.definition
  (#set! priority 105))

(generator_function_declaration name: (identifier) @function.definition
  (#set! priority 105))

(method_definition name: (property_identifier) @function.definition
  (#set! priority 105))

(variable_declarator name: (identifier) @function.definition
  value: [(arrow_function) (function_expression)]
  (#set! priority 105))

(assignment_expression left: (identifier) @function.definition
  right: [(arrow_function) (function_expression)]
  (#set! priority 105))

; --- constants --------------------------------------------------------------

((identifier) @constant
  (#lua-match? @constant "^[A-Z][A-Z0-9_]*$")
  (#set! priority 105))

; --- block closers ----------------------------------------------------------

(function_declaration body: (statement_block "}" @block.callable)
  (#set! priority 105))

(generator_function_declaration body: (statement_block "}" @block.callable)
  (#set! priority 105))

(method_definition body: (statement_block "}" @block.callable)
  (#set! priority 105))

(arrow_function body: (statement_block "}" @block.callable)
  (#set! priority 105))

(function_expression body: (statement_block "}" @block.callable)
  (#set! priority 105))

(class_declaration body: (class_body "}" @block.type)
  (#set! priority 105))

(if_statement consequence: (statement_block "}" @block.conditional)
  (#set! priority 105))

(else_clause (statement_block "}" @block.conditional)
  (#set! priority 105))

(try_statement body: (statement_block "}" @block.conditional)
  (#set! priority 105))

(catch_clause body: (statement_block "}" @block.conditional)
  (#set! priority 105))

(finally_clause body: (statement_block "}" @block.conditional)
  (#set! priority 105))

(switch_statement body: (switch_body "}" @block.conditional)
  (#set! priority 105))

(for_statement body: (statement_block "}" @block.loop)
  (#set! priority 105))

(for_in_statement body: (statement_block "}" @block.loop)
  (#set! priority 105))

(while_statement body: (statement_block "}" @block.loop)
  (#set! priority 105))

(do_statement body: (statement_block "}" @block.loop)
  (#set! priority 105))
