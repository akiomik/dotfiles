dotfiles
========

## Abstract

My dotfiles for the development environment on macOS, powered by [mise](https://mise.jdx.dev/) and [Homebrew](https://brew.sh/).

## Setup

1. Install [Homebrew](https://brew.sh/), and clone this repository:

```bash
git clone git@github.com:akiomik/dotfiles.git ~/.dotfiles
```

2. Install packages, including mise:

```bash
brew bundle install --file ~/.dotfiles/homebrew/Brewfile
```

3. Link the mise config, which declares all the other dotfiles:

```bash
mkdir -p ~/.config/mise
ln -s ~/.dotfiles/config/mise/config.toml ~/.config/mise/config.toml
```

4. Deploy dotfiles, and install tools:

```bash
mise dot apply
mise install
```

5. Install vim-plug and neovim plugins:

```bash
mise run dotfiles:setup
```

## Usage

```bash
mise dot status # show the state of dotfiles
mise dot diff   # show what `mise dot apply` would change
mise dot apply  # deploy dotfiles
```

To manage a new file, add it to this repository and declare it in `[dotfiles]` of [config/mise/config.toml](config/mise/config.toml).

## Notes

- `~/.config/gh/config.yml` and `~/.docker/config.json` are rewritten by the applications, so mise only adds missing keys to them.
- Machine-specific zsh settings go to `~/.zsh/zshrc.local` (linked from `~/.zsh/.zshrc.local`), which is not managed here.
- Agent skills are installed with `gh skill install`.
- `bin/less-highlight` requires `highlight`, which is not in the Brewfile.
- Packages commented out in the Brewfile with a reason are no longer available on Homebrew. Install them manually if needed.
