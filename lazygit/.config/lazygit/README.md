# lazygit

[lazygit](https://github.com/jesseduffield/lazygit) is a terminal UI for git.
The provided configuration uses the Catppuccin Mocha colors and registers
[diffbandit](https://github.com/CoreyKaylor/diffbandit) as diff renderer
(`git.diffRenderers`).

Only `config.yml` is tracked. The other files in `~/.config/lazygit`
(`state.yml`, `github_pull_requests.json`) are runtime state and must not be
committed, so the directory itself is not symlinked.
