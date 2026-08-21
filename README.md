# Contract Zed Extension

Zed extension for the [Contract](https://github.com/contractir/ContractIR) language:

- **Contract** (`.ct`) - the Contract programming language
- **ObjectIL** (`.oil`) - the Contract IR bytecode format
- **Contract Project** (`.ctproj`) - project files

Syntax highlighting, outline, brackets, and auto-indent are provided by three
purpose-built Tree-sitter grammars. Diagnostics, hover, go-to-definition, and
the rest come from the `ccl` language server (`ccl lsp`), which must be on
your `PATH`.

## Installing as a dev extension

1. Open Zed's extensions page (`zed: extensions`).
2. Click `Install Dev Extension` and select this directory.

## Grammars

The Tree-sitter grammars live in their own repositories:

| Grammar | Repository |
| --- | --- |
| `tree-sitter-contract` | https://github.com/Fy-nite/tree-sitter-contract |
| `tree-sitter-oil` | https://github.com/Fy-nite/tree-sitter-oil |
| `tree-sitter-ctproj` | https://github.com/Fy-nite/tree-sitter-ctproj |

`extension.toml` references them pinned to commit SHAs. After changing a
grammar, regenerate (`tree-sitter generate`), test, commit, push, and update
the matching `rev` in `extension.toml`.

## Language server

The extension launches `ccl lsp` found on your `PATH`. Settings under the
`ccl` key in Zed's language settings are forwarded to the server as
workspace configuration.
