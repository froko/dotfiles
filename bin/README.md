# bin

A handful of personal helper scripts. They are stowed into `~/.bin`, which
`.zshrc` prepends to `PATH`, so they are callable by name from anywhere.

```bash
cd ~/dotfiles
stow bin
```

## Scripts

### `brew-why`

Lists every installed Homebrew formula together with the formulae that depend on
it. Useful for working out whether something is safe to uninstall:

```bash
brew-why
```

### `workmux-add-branch`

Fetches all remotes, lets you pick a local or remote branch with fzf (most
recently updated first, with a log preview) and checks it out in a new
[workmux](https://github.com/raine/workmux) worktree via `workmux add`.
Branches that already have a worktree are left out, and a remote branch is
hidden when a local branch of the same name exists. Bound to `prefix B` in
[tmux](../tmux/.config/tmux/README.md).

### `workmux-open-worktree`

Lists the workmux worktrees of the current repository (main worktree excluded,
open ones marked), lets you pick one with fzf and opens it via `workmux open`,
switching to it if it is already open. Bound to `prefix O` in
[tmux](../tmux/.config/tmux/README.md).

### `workspace-init.sh`

Launches the applications that make up a working session: Google Chrome, Slack,
WezTerm and GitKraken. Bound to `alt-shift-i` in
[AeroSpace](../aerospace/README.md).

### `workspace-shutdown.sh`

Asks the session applications to quit, but only those actually running. It also
covers Brave Browser, so either browser is closed. Bound to `alt-shift-q` in
[AeroSpace](../aerospace/README.md).

Both workspace scripts hold their own hard-coded application list — edit them
when your toolset changes.
