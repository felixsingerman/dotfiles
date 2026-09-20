# dotfiles

Felix's shell, git and Claude Code configuration, kept so a new Mac can be set up
without redoing it by hand. Private repo — it contains host and account details,
though no credentials.

## What's here

| File | What it does |
|---|---|
| `home/.zshrc` | zsh config: oh-my-zsh, powerlevel10k prompt, aliases, PATH |
| `home/.zprofile` | login-shell setup, Homebrew shellenv |
| `home/.bashrc` | bash fallback, for scripts that assume bash |
| `home/.gitconfig` | identity, and `gh` as the GitHub credential helper |
| `home/.ssh/config` | SSH host entries. **Keys are deliberately not here** |
| `home/.claude/settings.json` | Claude Code settings: statusline, enabled plugins, permissions |

## Restoring on a new Mac

```sh
git clone git@github.com:felixsingerman/dotfiles.git ~/code/dotfiles
cd ~/code/dotfiles && ./install.sh
```

`install.sh` backs up anything it would overwrite to `~/.dotfiles-backup-<date>/`
and then symlinks these files into `$HOME`, so future edits stay in the repo.

Prerequisites the files assume, install these first:

```sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
brew install gh git
sh -c "$(curl -fsSL https://raw.github.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
brew install romkatv/powerlevel10k/powerlevel10k
gh auth login
```

## What is deliberately excluded

- **SSH private keys** (`~/.ssh/id_*`) — never commit these. Generate new ones, or
  move them from the old machine over an encrypted channel.
- **`~/.claude` beyond settings.json** — 2.5 GB of caches, session history, project
  state and memory. Machine-local, and the memory files hold personal notes.
- **Anything with a token in it.** `.zshrc` keeps secrets out by design; the one
  mention of the word is a note to use Keychain, 1Password or `.env` files.
