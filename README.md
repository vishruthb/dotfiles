# dotfiles

Personal dotfiles. `setup.sh` symlinks everything into place, so editing a
config in `$HOME` edits this repo.

## Structure

```
shell/    → .zshrc, .zshenv, .bashrc, .bash_profile, .profile, .condarc
git/      → .gitconfig, global gitignore, allowed_signers
editor/   → .vimrc, nvim (NvChad v2 + lua/custom), starship.toml, zed settings
tmux/     → .tmux.conf
ghostty/  → Ghostty config and themes
gh/       → GitHub CLI config.yml
Brewfile  → every Homebrew formula, cask and tap from the main machine
```

## Set up a new machine

```bash
git clone https://github.com/vishruthb/dotfiles.git ~/dotfiles
cd ~/dotfiles && bash setup.sh
```

An existing file is moved to `<name>.bak-<timestamp>` before it is linked.

## Tools the configs expect

```bash
# Everything, or pick the ones you want out of the Brewfile
brew bundle --file=~/dotfiles/Brewfile

# oh-my-zsh and the three custom plugins that .zshrc loads
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended --keep-zshrc
cd ~/.oh-my-zsh/custom/plugins
git clone https://github.com/Aloxaf/fzf-tab
git clone https://github.com/zsh-users/zsh-autosuggestions
git clone https://github.com/zdharma-continuum/fast-syntax-highlighting
```

Every tool is optional: `.zshrc` checks for each one before using it. The same
goes for miniconda (`~/miniconda3`), nvm (`~/.nvm`) and bun (`~/.bun`).

## Machine-specific git settings

Commits and tags are signed with `~/.ssh/id_ed25519.pub`, so that key has to
exist before the first commit.

`.gitconfig` includes `~/.gitconfig.local`, which is not tracked. Put the gh
credential helper there (copy the `[credential ...]` sections that
`gh auth setup-git` writes) along with anything else that only applies to one
machine.
