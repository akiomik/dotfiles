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

4. Deploy dotfiles, and install tools and agent skills:

```bash
mise dot apply
mise install
mise skills sync --global
```

5. Apply macOS defaults, and log in again to reflect all of them:

```bash
mise bootstrap macos defaults apply
```

6. Install vim-plug and neovim plugins:

```bash
curl -fLo ~/.config/nvim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/d80f495fabff8446972b8695ba251ca636a047b0/plug.vim # 0.14.0
nvim --headless +'PlugInstall --sync' +qall
```

7. Install the apps which Homebrew cannot install:

- [Power Protect for Amphetamine 5.x](https://x74353.github.io/Amphetamine-Power-Protect/), which keeps a MacBook awake with the lid closed. Amphetamine 6 needs [another version](https://github.com/x74353/Amphetamine#powerprotect-for-amphetamine-6-).
- The apps listed in "Install manually" of the [Brewfile](homebrew/Brewfile), if needed.

## Usage

```bash
mise dot status # show the state of dotfiles
mise dot diff   # show what `mise dot apply` would change
mise dot apply  # deploy dotfiles
```

To manage a new file, add it to this repository and declare it in `[dotfiles]` of [config/mise/config.toml](config/mise/config.toml).

### macOS defaults

```bash
mise run defaults:diff                        # show the settings which differ from the config
mise bootstrap macos defaults apply --dry-run # show what would be written
mise bootstrap macos defaults apply           # overwrite the current values with the config
```

Always check `mise run defaults:diff` before applying, because settings changed in System Settings are overwritten. To keep such a change, update `[bootstrap.settings.macos]` of the config instead. Some changes are reflected after logging in again.

To manage a new setting, compare the output of `defaults read` before and after changing it in System Settings.

## Notes

- Do not run `mise bootstrap` without a subcommand, since it also overwrites macOS defaults.
- Changes of macOS settings which are not declared in the config are not detected. Removing a declaration does not restore the default value, so run `defaults delete` as well.
- `~/.config/gh/config.yml` and `~/.docker/config.json` are rewritten by the applications, so mise only adds missing keys to them.
- Machine-specific zsh settings go to `~/.zsh/zshrc.local` (linked from `~/.zsh/.zshrc.local`), which is not managed here.
- Agent skills are declared in `[skills]` of the mise config. To update one, change its `ref` to the same version as the gh extension, then run `mise install` and `mise skills sync --global`.
