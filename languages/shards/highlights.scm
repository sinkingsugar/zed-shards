; Comments
(comment) @comment

; Vector constructors - @f2, @f3, @f4, @i2, @i3, @i4, @color (highlight the whole thing)
(func_call 
  (var_name (low_iden) @_vector_name)
  (#match? @_vector_name "^(f[234]|i[234]|color)$")) @type.builtin

; Other function calls with @ prefix  
(func_call "@" @keyword)
(func_call (var_name) @function.builtin)

; Shard calls (capitalized functions)
(shard_call (shard_name) @function.call)

; Parameter names (uppercase with colon)
(param_name) @parameter

; String literals
(simple_string) @string
(complex_string) @string

; Numbers
(integer) @number
(float) @number
(hex_number) @number

; Booleans and null
(boolean) @constant.builtin
(null) @constant.builtin

; Enums
(enum) @type

; Operators
"|" @operator
"=" @operator
">=" @operator
">>" @operator
">" @operator

; Punctuation
"(" @punctuation.bracket
")" @punctuation.bracket
"[" @punctuation.bracket
"]" @punctuation.bracket
"{" @punctuation.bracket
"}" @punctuation.bracket
":" @punctuation.delimiter

; Variables
(var_name) @variable
(low_iden) @variable

; Table keys
(table_entry (table_key) @property)

; Take operations
(take_table) @variable.special
(take_seq) @variable.special

; Assignment operators
(assign_op) @operator
