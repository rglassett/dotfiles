# Dotfiles

### Installation

Install [Homebrew]. Follow the instructions to add it to your `$PATH`.

```sh
git clone https://github.com/rglassett/dotfiles.git $HOME/.dotfiles

# Command line tools
brew install git \
    nvm \
    openssl \
    rbenv \
    readline \
    ruby-build \
    rcm \
    tmux \
    vim \
    zsh

# GUI applications
brew install 1password \
    dropbox \
    google-chrome \
    hammerspoon \
    iterm2 \
    spectacle

mkdir $HOME/.nvm

env RCRC=$HOME/.dotfiles/rcrc rcup

open $HOME/.iTerm2/Solarized\ Dark\ Deutan.itermcolors
open $HOME/.iTerm2/Solarized\ Light\ Deutan.itermcolors

vim "+:PlugInstall" "+:qa"
```

[Homebrew]: https://brew.sh/
