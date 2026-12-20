# dotfiles

Personal dotfiles. `setup.sh` symlinks everything into place, so editing a
config in `$HOME` edits this repo.

## Structure

```
shell/    → .zshrc, .zshenv, .bashrc, .bash_profile, .profile
git/      → .gitconfig, .gitignore, global gitignore, allowed_signers
editor/   → .vimrc, nvim (NvChad v2 + lua/custom), starship.toml, zed settings
tmux/     → .tmux.conf
ghostty/  → Ghostty config and themes
gh/       → GitHub CLI config.yml
```

## Set up a new machine

```bash
git clone https://github.com/vishruthb/dotfiles.git ~/dotfiles
cd ~/dotfiles && bash setup.sh
```

An existing file is moved to `<name>.bak-<timestamp>` before it is linked.

## Tools the configs expect

```bash
brew install starship zoxide direnv fzf fd bat eza neovim lazygit tmux gh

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

`.gitconfig` includes `~/.gitconfig.local`, which is not tracked. Put the gh
credential helper there (copy the `[credential ...]` sections that
`gh auth setup-git` writes) along with anything else that only applies to one
machine.
