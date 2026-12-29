# nvim-config

Personal Neovim config (Neovim >= 0.13, lazy.nvim, catppuccin mocha).

## Install

```sh
brew install neovim ripgrep fd tree-sitter-cli imagemagick uv
git clone https://github.com/ima-helikoptaaa/nvim-config ~/.config/nvim

# Python host for Molten / debugger
uv venv ~/.local/share/nvim/py
uv pip install --python ~/.local/share/nvim/py pynvim jupyter_client debugpy

nvim   # plugins + LSPs/formatters (Mason) install on first launch
```

Set `WORK_MACHINE=1` in your shell to disable wakatime, neocursor, avante and other personal integrations.
