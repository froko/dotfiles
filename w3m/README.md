# w3m

[w3m](https://w3m.sourceforge.net/) is a text-based web browser and pager. It is
also used by [newsboat](../newsboat/.config/newsboat/README.md) to open
articles.

The configuration consists of two files in `~/.w3m`:

- `config`: Colors, image settings and quit behavior.
- `keymap`: Key binding overrides.

Since `~/.w3m` also holds runtime data (history, cookies, cache), only the two
files are linked, not the directory:

```bash
mkdir -p ~/.w3m
ln -s ~/dotfiles/w3m/.w3m/config ~/.w3m/config
ln -s ~/dotfiles/w3m/.w3m/keymap ~/.w3m/keymap
```

## Key bindings

The `keymap` file adds vim-style bindings on top of the w3m defaults, so `h`,
`j`, `k`, `l`, `g`, `G`, `/`, `?`, `n` and `N` work as in vim. A numeric prefix
such as `5j` works too (`vi_prec_num`).

Scrolling:

- `Ctrl+d` / `Ctrl+u`: Half page down / up.
- `Ctrl+f` / `Ctrl+b`: Page down / up.
- `Ctrl+e` / `Ctrl+y`: Scroll one line down / up.

Navigation:

- `Tab`: Next link.
- `Enter`: Follow the link under the cursor.
- `o` / `O`: Open a URL in the current / a new tab.
- `r`: Reload the page.
- `B`: Close the current page and return to the previous one.
- `M`: Open the page in the system browser (`extbrowser open`).

Tabs:

- `t`: Open the current page in a new tab.
- `d`: Close the tab.
- `{` / `}`: Previous / next tab.

Other:

- `q`: Quit immediately. By default, it asks for confirmation.
- `Ctrl+o`: Open the options panel (`o` is used for opening URLs).
- `L`: List all links of the page.

Searching is case-insensitive unless the pattern contains an upper-case letter
(`smartcase_search`) and wraps around at the end of the page.

## Theme

The colors follow the Catppuccin Macchiato roles: links are blue, visited links
mauve, images teal, form elements green, search marks yellow and the active link
red. w3m only accepts the eight named ANSI colors (no hex or 256-color values),
so the actual shades come from the terminal palette. To get real Macchiato
colors, the terminal itself needs the Catppuccin Macchiato scheme (wezterm is
currently set to Mocha).

## Images

The config enables inline images using the iTerm2 protocol (OSC 1337), which
wezterm supports. However, the Homebrew formula builds w3m with
`--disable-image`, so images do nothing with the Homebrew build. Check with
`w3m -version`: the options list must contain `image`. Without it, the image
settings are silently ignored.

To get image support, build w3m from source (image support is on by default in
upstream's `configure`; this build has not been tested):

```bash
brew uninstall w3m
git clone https://git.sr.ht/~rkta/w3m && cd w3m
./configure --enable-image --with-ssl=$(brew --prefix openssl)
make && make install
```

Notes:

- The image protocol is selected with `inline_img_protocol` (`3` = OSC 1337, `2`
  = sixel via `img2sixel`, `4` = kitty via ImageMagick).
- Images do not show up inside tmux, as w3m does not wrap the escape sequences
  for passthrough. Use it outside of tmux.
- With the iTerm2 protocol, images that do not fit on screen are squashed
  instead of cropped.
