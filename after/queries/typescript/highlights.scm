; extends
; itzt, TypeScript.
;
; Three jobs:
;   1. a declared name is the anchor of its line, so paint it blue
;   2. a callable definition is the only bold thing in the file
;   3. a block closer carries the hue of the block it closes
;
; The opener keywords already come from the standard captures
; (@keyword.function, @keyword.repeat, @keyword.conditional), so only the
; closers need a rule here.

; --- declared names ---------------------------------------------------------

(variable_declarator name: (identifier) @declname
  (#set! priority 105))

(variable_declarator name: (object_pattern (shorthand_property_identifier_pattern) @declname)
  (#set! priority 105))

(variable_declarator name: (object_pattern (pair_pattern value: (identifier) @declname))
  (#set! priority 105))

(variable_declarator name: (array_pattern (identifier) @declname)
  (#set! priority 105))

; Class fields and object keys are properties, not variable bindings. The LSP
; reports them as `property`, so leave them as members (grey) to keep the
; treesitter and semantic-token paths in agreement.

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
; The ecma query colours any identifier that starts with a capital as a type.
; That reads MAX_SEGMENTS as if it were a class, so take the all-caps names
; back. Mixed-case names like Segment are left alone.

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

(interface_declaration body: (interface_body "}" @block.type)
  (#set! priority 105))

(enum_declaration body: (enum_body "}" @block.type)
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
