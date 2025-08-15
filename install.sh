#!/bin/bash

# Install homebrew
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Install dependencies
brew install \
  # IDE
  tmux \
  tmuxinator \
  neovim \

  # Tools
  fzf \
  ripgrep \
  fd \
  jq \
  htop \

  # Languages
  node \
  go \

  # Language servers
  lua-language-server \
  typescript-language-server \
  golangci-lint \
  golangci-lint-langserver

  # Apps
  ghostty \
  raycast

npm install -g \
  @anthropic-ai/claude-code \
  macos-notify-mcp

git clone --depth 1 https://github.com/wbthomason/packer.nvim\
 ~/.local/share/nvim/site/pack/packer/start/packer.nvim
