; Classes
(class_declaration
  name: (identifier) @name
  (#set! "kind" "Class")) @symbol

; Interfaces
(interface_declaration
  name: (identifier) @name
  (#set! "kind" "Interface")) @symbol

; Methods
(method_declaration
  name: (identifier) @name
  (#set! "kind" "Method")) @symbol

; Constructors
(constructor_declaration
  name: (identifier) @name
  (#set! "kind" "Constructor")) @symbol

; Enums
(enum_declaration
  name: (identifier) @name
  (#set! "kind" "Enum")) @symbol

; Enum constants
(enum_constant
  name: (identifier) @name
  (#set! "kind" "EnumMember")) @symbol

; Fields/Properties
(field_declaration
  declarator: (variable_declarator
    name: (identifier) @name)
  (#set! "kind" "Field")) @symbol
