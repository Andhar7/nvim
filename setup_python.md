# Python Environment Setup for Neovim

Your Neovim configuration has been upgraded with professional Python and Django development capabilities!

## What's Been Configured

### 1. Language Server Protocol (LSP)
- **Pyright**: Advanced type checking and intellisense
- **Python-LSP**: Additional features and Django support
- **Ruff**: Ultra-fast Python linter and formatter (replaces flake8 + black)

### 2. Django Support
- Django template syntax highlighting
- Auto-detection of Django templates
- Django-specific debugging configurations
- Virtual environment integration

### 3. Debugging
- Python debugging with debugpy
- Django runserver debugging
- Django test debugging
- Integrated DAP UI

### 4. Testing
- Neotest integration for running Python/Django tests
- Test discovery and execution
- Debug test capabilities

### 5. Key Bindings

#### Python/Django Commands:
- `<leader>pm` - Django manage.py
- `<leader>pr` - Django runserver
- `<leader>ps` - Django shell
- `<leader>pM` - Django makemigrations
- `<leader>pt` - Django test
- `<leader>pI` - Install requirements.txt
- `<leader>pf` - Format Python code with ruff
- `<leader>pl` - Lint Python code with ruff

#### Virtual Environment:
- `<leader>vs` - Select virtual environment
- `<leader>vc` - Select cached virtual environment

#### Testing:
- `<leader>tt` - Run single test
- `<leader>tT` - Run all tests in file
- `<leader>td` - Debug test
- `<leader>ts` - Toggle test summary
- `<leader>to` - Open test output

#### Debugging:
- `<F5>` - Continue debugging
- `<F10>` - Step over
- `<F11>` - Step into
- `<F12>` - Step out
- `<leader>db` - Toggle breakpoint
- `<leader>dB` - Set conditional breakpoint
- `<leader>dr` - Open debug REPL

## Required Tools Installation

Run these commands in Neovim to install all necessary tools:

```vim
:MasonInstall pyright
:MasonInstall python-lsp-server
:MasonInstall ruff
:MasonInstall debugpy
:MasonInstall mypy
```

## Setup Steps

1. **Install debugpy virtual environment** (for debugging):
   ```bash
   mkdir -p ~/.virtualenvs
   python -m venv ~/.virtualenvs/debugpy
   ~/.virtualenvs/debugpy/bin/pip install debugpy
   ```

2. **For Django projects**, ensure you have a `requirements.txt` file

3. **Restart Neovim** to load all new configurations

## Features

- ✅ Auto-formatting on save
- ✅ Comprehensive error detection
- ✅ Django template syntax highlighting
- ✅ Virtual environment auto-detection
- ✅ Integrated testing and debugging
- ✅ Code completion and type hints
- ✅ Import organization
- ✅ Professional Python development workflow

Your Neovim is now configured as a powerful Python/Django IDE!