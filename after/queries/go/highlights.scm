; extends
; itzt, Go.
;
; `func`, `for`, `if`, `switch` and the rest already carry the right capture
; names. This file adds declared names and the brace that closes each kind of
; block.

; --- declared names ---------------------------------------------------------

(short_var_declaration
  left: (expression_list (identifier) @declname)
  (#set! priority 105))

(var_declaration
  (var_spec name: (identifier) @declname)
  (#set! priority 105))

(const_declaration
  (const_spec name: (identifier) @declname)
  (#set! priority 105))

; --- callable definitions ---------------------------------------------------

(function_declaration name: (identifier) @function.definition
  (#set! priority 105))

(method_declaration name: (field_identifier) @function.definition
  (#set! priority 105))

; --- block closers ----------------------------------------------------------

(function_declaration body: (block "}" @block.callable)
  (#set! priority 105))

(method_declaration body: (block "}" @block.callable)
  (#set! priority 105))

(func_literal body: (block "}" @block.callable)
  (#set! priority 105))

(if_statement consequence: (block "}" @block.conditional)
  (#set! priority 105))

(if_statement alternative: (block "}" @block.conditional)
  (#set! priority 105))

(expression_switch_statement "}" @block.conditional
  (#set! priority 105))

(type_switch_statement "}" @block.conditional
  (#set! priority 105))

(select_statement "}" @block.conditional
  (#set! priority 105))

(for_statement body: (block "}" @block.loop)
  (#set! priority 105))

(type_declaration
  (type_spec type: (struct_type (field_declaration_list "}" @block.type)))
  (#set! priority 105))

(type_declaration
  (type_spec type: (interface_type "}" @block.type))
  (#set! priority 105))
