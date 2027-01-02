# My dot files

## Installation

Please refer to the [INSTALL.md](INSTALL.md) file for detailed application
installation instructions.

Clone the repository to your home directory:

```bash
git clone https://github.com/froko/dotfiles.git ~/dotfiles
```

To make it your own, you can fork the repository first and then clone your fork.

Link the files using the `ln -s` command:

```bash
cd ~/dotfiles
ln -s aerospace/.config/aerospace ~/.config/aerospace
ln -s bat/.config/bat ~/.config/bat
ln -s bin/.bin ~/.bin
ln -s hunk/.config/hunk ~/.config/hunk
ln -s just/.config/just ~/.config/just
mkdir -p ~/.config/lazygit
ln -s ~/dotfiles/lazygit/.config/lazygit/config.yml ~/.config/lazygit/config.yml
ln -s newsboat/.config/newsboat ~/.config/newsboat
ln -s nvim/.config/nvim ~/.config/nvim
ln -s presenterm/.config/presenterm ~/.config/presenterm
ln -s tmux/.config/tmux ~/.config/tmux
ln -s vim/.vimrc ~/.vimrc
mkdir -p ~/.w3m
ln -s ~/dotfiles/w3m/.w3m/config ~/.w3m/config
ln -s ~/dotfiles/w3m/.w3m/keymap ~/.w3m/keymap
ln -s yazi/.config/yazi ~/.config/yazi
ln -s zk/.config/zk ~/.config/zk
ln -s zsh/.zshrc ~/.zshrc
ln -s wezterm/.config/wezterm ~/.config/wezterm
ln -s zed/.config/zed ~/.config/zed
```

Or use [GNU Stow](https://www.gnu.org/software/stow/manual/stow.html) to manage
the symlinks:

```bash
cd ~/dotfiles
stow aerospace bat bin hunk just lazygit newsboat nvim presenterm tmux vim w3m yazi zk zsh
stow wezterm zed
```

The `jetbrains` and `windows` directories are not stowed — see their
documentation below for placement instructions.

## Documentation

For detailed documentation refer to the individual README files in their config
directories:

- [aerospace](aerospace/README.md)
- [bat](bat/.config/bat/README.md)
- [bin](bin/README.md)
- [hunk](hunk/.config/hunk/README.md)
- [jetbrains](jetbrains/README.md)
- [just](just/.config/just/README.md)
- [lazygit](lazygit/.config/lazygit/README.md)
- [newsboat](newsboat/.config/newsboat/README.md)
- [nvim](nvim/.config/nvim/README.md)
- [presenterm](presenterm/.config/presenterm/README.md)
- [tmux](tmux/.config/tmux/README.md)
- [vim](vim/README.md)
- [w3m](w3m/README.md)
- [yazi](yazi/.config/yazi/README.md)
- [zk](zk/.config/zk/README.md)
- [zsh](zsh/README.md)
- [wezterm](wezterm/.config/wezterm/README.md)
- [zed](zed/.config/zed/README.md)
- [Homebrew](homebrew/README.md)

## References

- [typecraft - The Modern Programmer](https://typecraft.dev/) A great learning
  resource for NeoVim, Tmux, and more.
- [typecraft](https://www.youtube.com/@typecraft_dev) YouTube channel
- [DevOps Toolbox](https://www.youtube.com/@devopstoolbox) YouTube channel
- [Coding with Sphere](https://www.youtube.com/@codingwithsphere) YouTube
  channel
- [Josean Martinez](https://www.youtube.com/@joseanmartinez) YouTube channel
- [Mischa van den Burg](https://www.youtube.com/@mischavandenburg) YouTube
  channel
- [TJ DeVries](https://www.youtube.com/@teej_dv) YouTube channel
- [Sebastian Daschner](https://www.youtube.com/@SebastianDaschnerIT) YouTube
  channel
- [Marco Peluso](https://www.youtube.com/@marco_peluso) YouTube channel
- [The Primeagen](https://www.youtube.com/@ThePrimeagen) YouTube channel
