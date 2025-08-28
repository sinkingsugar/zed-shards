; Syntax injections for Shards
; This file defines how to highlight embedded languages within Shards code

; JSON strings in HTTP requests and data processing
((string) @injection.content
 (#match? @injection.content "^\"\\{.*\\}\"$")
 (#set! injection.language "json"))

; URL patterns in HTTP requests
((string) @injection.content
 (#match? @injection.content "^\"https?://.*\"$")
 (#set! injection.language "url"))

; SQL-like query strings
((string) @injection.content
 (#match? @injection.content "^\"(SELECT|INSERT|UPDATE|DELETE).*\"$")
 (#set! injection.language "sql"))