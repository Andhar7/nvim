# Go Development Setup

## Manual Go Tools Installation

Since some Go tools had installation issues through Mason, you can install them manually:

### Prerequisites
Make sure Go is installed and `$GOPATH/bin` is in your PATH:
```bash
go version
echo $PATH | grep -o "$GOPATH/bin\|$HOME/go/bin"
```

### Install Go Tools Manually

```bash
# Go Language Server (since Mason installation failed)
go install golang.org/x/tools/gopls@latest

# Go formatter (replaces gofumpt)
go install mvdan.cc/gofumpt@latest

# Go linter (alternative to golangci-lint)
go install github.com/mgechev/revive@latest

# Or install golangci-lint (recommended meta-linter)
go install github.com/golangci/golangci-lint/cmd/golangci-lint@latest
```

### Verify Installation
```bash
which gopls
which gofumpt
which revive
which golangci-lint
```

## Current LSP Setup

Your Go development is already configured with:
- **gopls**: Go Language Server (handles completions, definitions, references)
- **EFM**: Handles formatting/linting when tools are available

## Alternative: Use gopls Built-in Features

gopls has built-in formatting capabilities:
- Uses `gofmt` by default
- Can be configured to use `goimports`
- Supports organize imports

## Manual Tool Configuration

If you install the tools manually, EFM will automatically detect and use them since the configuration uses `pcall()` to safely load available tools.

## Troubleshooting

1. **gopls installation failed**: This might be due to Go version compatibility. Try:
   ```bash
   go install golang.org/x/tools/gopls@latest
   ```

2. **Tools not working**: Ensure they're in your PATH and restart Neovim.

3. **Check tool versions**:
   ```bash
   gopls version
   gofumpt --version
   revive --version
   ```