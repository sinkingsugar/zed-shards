# Zed Shards Extension

A comprehensive Zed editor extension providing full language support for the Shards data flow programming language.

## Features

### 🎨 **Complete Syntax Highlighting**
- **Data Flow Operators**: Pipe (`|`), assignment (`=`, `>=`, `>`, `>>`), and flow control
- **Shard Functions**: Capitalized function calls (e.g., `Math.Sin`, `UI.Area`, `Http.Get`)
- **Decorators**: Built-in decorators (`@wire`, `@template`, `@define`, `@mesh`, etc.)
- **Vector Types**: Special highlighting for vector constructors (`@f3`, `@i4`, etc.)
- **Named Parameters**: Proper highlighting for named parameter syntax (`Name: value`)
- **Data Types**: Comprehensive support for strings, numbers, booleans, vectors, sequences, and tables
- **Comments**: Line comments starting with `;`

### 🏗️ **Code Structure Support**
- **Outline View**: Navigate through wires, templates, and definitions
- **Code Folding**: Collapse blocks and complex expressions
- **Bracket Matching**: Auto-closing and matching for `()`, `[]`, `{}`
- **Text Objects**: Smart selection of functions, blocks, and data structures

### 🔧 **Language Features**
- **File Association**: Automatic recognition of `.shards` files
- **Syntax Injection**: Enhanced highlighting for embedded JSON, URLs, and SQL
- **Error Recovery**: Robust parsing even with incomplete code
- **Incremental Parsing**: Fast re-parsing during editing

## Supported Syntax

### Data Flow (Core of Shards)
```shards
; Basic pipe operations
5 | Add(3) | Mul(2.0) = result
input | Transform | Filter(IsMore(10)) > output

; Variable assignments
"Hello" = message          ; immutable
0 >= counter              ; mutable  
counter | Add(1) > counter ; update
6 >> numbers              ; append
```

### Wire Declarations
```shards
@wire(data-processor {
    input-data 
    | Transform 
    | Filter(IsMore(threshold))
    | Map({Mul(2)})
    | Reduce(Add 0) 
    > processed-result
})
```

### Template Definitions
```shards
@template(http-request [url headers] {
    Http.Get(
        URL: url
        Headers: headers
        Timeout: 30
    )
})
```

### Data Types
```shards
; Vectors
@f3(1.0 2.0 3.0) = position
@i4(255 128 64 255) = color

; Sequences and Tables
[1 2 3 4 5] = numbers
{name: "Alice" age: 30} = person

; All primitive types
"string" = text
42 = integer
3.14 = float
0xFF = hex
true = boolean
none = null_value
```

### Named Parameters
```shards
Http.Post(
    URL: "https://api.example.com/data"
    Headers: {
        "Content-Type": "application/json"
        "Authorization": token
    }
    Body: payload
)
```

### Control Flow
```shards
; Conditionals
value | If(IsMore(10) 
    {"Greater" | Log} 
    {"Smaller" | Log}
)

; Loops
[1 2 3] | ForEach({
    Mul(2) | Log("Doubled")
})

; Pattern matching
input | Match([
    "start" {"Starting..." | Log}
    "stop" {"Stopping..." | Log}
    none {"Unknown command" | Log}
])
```

## Installation

### Prerequisites
- [Zed Editor](https://zed.dev/) installed
- [Node.js](https://nodejs.org/) (for building the Tree-sitter grammar)
- [Tree-sitter CLI](https://tree-sitter.github.io/tree-sitter/creating-parsers#installation) (`npm install -g tree-sitter-cli`)

### Build and Install

1. **Clone or download this extension**:
   ```bash
   git clone https://github.com/fragcolor-xyz/zed-shards-extension.git
   cd zed-shards-extension
   ```

2. **Build the Tree-sitter grammar**:
   ```bash
   ./build.sh
   ```
   
   Or manually:
   ```bash
   cd grammars/shards
   npm install
   npx tree-sitter generate
   npx tree-sitter build --wasm
   ```

3. **Install in Zed**:
   - Open Zed
   - Press `Cmd/Ctrl + Shift + X` to open Extensions
   - Click "Install Dev Extension"
   - Navigate to the extension directory
   - Select the folder containing `extension.toml`

4. **Test the installation**:
   - Create a new file with `.shards` extension
   - Start typing Shards code to see syntax highlighting

## File Structure

```
zed-shards-extension/
├── extension.toml              # Extension configuration
├── languages/shards/
│   ├── config.toml            # Language configuration
│   ├── highlights.scm         # Syntax highlighting rules
│   ├── outline.scm            # Code structure navigation
│   ├── injections.scm         # Syntax injection rules
│   └── textobjects.scm        # Text object definitions
├── grammars/shards/
│   ├── grammar.js             # Tree-sitter grammar
│   ├── package.json           # NPM configuration
│   └── src/                   # Generated parser files
├── test.shards                # Comprehensive test file
├── build.sh                   # Build script
├── README.md                  # This file
└── LICENSE                    # MIT License
```

## Development

### Modifying the Grammar

1. Edit `grammars/shards/grammar.js` to modify parsing rules
2. Run `./build.sh` to regenerate the parser
3. Restart Zed to see changes

### Updating Syntax Highlighting

1. Edit `languages/shards/highlights.scm` to modify highlighting rules
2. Restart Zed to see changes (no rebuild needed)

### Testing

Use the included `test.shards` file to verify all language features are working correctly. It contains comprehensive examples of every Shards language construct.

## Language Reference

This extension supports the complete Shards language specification including:

- **Data Flow Programming**: Pipe-based operations and transformations
- **Wire System**: Modular code organization with `@wire` declarations
- **Template System**: Reusable code blocks with `@template`
- **Type System**: Strong typing with `@type` definitions
- **Concurrency**: Mesh-based scheduling and parallel execution
- **Built-in Shards**: Math, String, UI, HTTP, and data manipulation operations
- **Control Flow**: Conditionals, loops, and pattern matching
- **Error Handling**: `Maybe` blocks and error recovery

## Contributing

Contributions are welcome! Please feel free to:

- Report bugs or issues
- Suggest new features
- Submit pull requests
- Improve documentation

## License

MIT License - see [LICENSE](LICENSE) file for details.

## Acknowledgments

- Built for the [Shards](https://github.com/fragcolor-xyz/shards) data flow programming language
- Uses [Tree-sitter](https://tree-sitter.github.io/) for parsing
- Designed for the [Zed](https://zed.dev/) editor